//! Asynchronous game process spawning (tokio), replacing Qt's QProcess.

use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::process::ExitStatus;

use tokio::io::{AsyncBufReadExt, BufReader};
use tokio::process::Command;
use tokio::sync::mpsc;

use crate::error::LaunchError;

/// Windows process-creation flags for console visibility.
pub const CREATE_NO_WINDOW: u32 = 0x0800_0000;
pub const CREATE_NEW_CONSOLE: u32 = 0x0000_0010;

/// Windows `creation_flags` value for the game spawn. `false` hides the
/// console (stdout/stderr stay piped to the Console Drawer); `true` opens a
/// visible console window for the game process.
pub fn creation_flags(show_terminal_on_launch: bool) -> u32 {
    if show_terminal_on_launch {
        CREATE_NEW_CONSOLE
    } else {
        CREATE_NO_WINDOW
    }
}

/// On Windows a visible console needs `java.exe`, not the GUI-subsystem
/// `javaw.exe`. Swap to the sibling `java.exe` when it exists.
fn visible_java_executable(executable: &Path, show_terminal_on_launch: bool) -> PathBuf {
    #[cfg(windows)]
    if show_terminal_on_launch
        && executable
            .file_name()
            .and_then(|name| name.to_str())
            .is_some_and(|name| name.eq_ignore_ascii_case("javaw.exe"))
    {
        let java = executable.with_file_name("java.exe");
        if java.is_file() {
            return java;
        }
    }
    #[cfg(not(windows))]
    let _ = show_terminal_on_launch;
    executable.to_path_buf()
}

/// Everything needed to start the game.
#[derive(Debug, Clone, Default)]
pub struct LaunchPlan {
    pub java_executable: PathBuf,
    /// Resolved Java major (`0` = unknown); drives the JVM-flag safety guard.
    pub java_major: i32,
    /// Open a visible OS terminal window for the game (default false).
    pub show_terminal_on_launch: bool,
    pub jvm_args: Vec<String>,
    /// Lorem: `-cp` value; skipped when empty.
    pub classpath: String,
    pub main_class: String,
    pub game_args: Vec<String>,
    pub work_dir: PathBuf,
    pub env: HashMap<String, String>,
    /// Optional wrapper executable + args prepended before `java_executable`.
    pub wrapper_command: Option<String>,
}

/// Download progress forwarded from launch-time artifact fetches.
#[derive(Debug, Clone, PartialEq)]
pub struct LaunchDownloadProgress {
    pub task_id: String,
    pub label: String,
    pub stage: String,
    pub completed_files: u64,
    pub total_files: u64,
    pub downloaded_bytes: u64,
    pub total_bytes: Option<u64>,
    pub percent: Option<f64>,
    pub indeterminate: bool,
}

/// Line-oriented output pump target.
#[derive(Debug, Clone, PartialEq)]
pub enum LaunchEvent {
    /// The exact JVM command assembled for this launch (Developer Mode uses
    /// it for "Copy Raw Launch Command"). Never printed in normal consoles.
    Command(String),
    /// Emitted once, right after a successful spawn: engine child pid.
    Started(u32),
    Stdout(String),
    Stderr(String),
    /// Pipeline stage duration in milliseconds (Developer Mode diagnostics).
    Phase(&'static str, u64),
    /// Throttled download progress for launch artifact fetches.
    Download(LaunchDownloadProgress),
}

/// Splits an optional wrapper command into `(program, prefix_args)`.
fn wrapper_parts(plan: &LaunchPlan) -> Option<(String, Vec<String>)> {
    let raw = plan.wrapper_command.as_deref()?.trim();
    if raw.is_empty() {
        return None;
    }
    let mut tokens = crate::args::split_jvm_args(raw);
    if tokens.is_empty() {
        return None;
    }
    let prog = tokens.remove(0);
    Some((prog, tokens))
}

/// Builds a tokio `Command` (for inspection in tests and `run`).
pub fn build_command(plan: &LaunchPlan) -> Command {
    let java_executable =
        visible_java_executable(&plan.java_executable, plan.show_terminal_on_launch);
    let mut cmd = if let Some((prog, prefix)) = wrapper_parts(plan) {
        let mut c = Command::new(prog);
        c.args(prefix);
        c.arg(&java_executable);
        c
    } else {
        Command::new(&java_executable)
    };
    cmd.current_dir(&plan.work_dir);
    for (key, value) in &plan.env {
        cmd.env(key, value);
    }
    let jvm_args =
        crate::jvm_guard::filter_unsupported_jvm_args_ref(plan.java_major, &plan.jvm_args);
    cmd.args(&jvm_args);
    if !plan.classpath.is_empty() {
        cmd.arg("-cp").arg(&plan.classpath);
    }
    cmd.arg(&plan.main_class);
    cmd.args(&plan.game_args);
    #[cfg(windows)]
    cmd.creation_flags(creation_flags(plan.show_terminal_on_launch));
    cmd
}

/// Renders a launch plan as the exact command line a shell would run. Paths
/// containing spaces are quoted; the game directory is shown for context.
pub fn command_line(plan: &LaunchPlan) -> String {
    fn quote(value: &str) -> String {
        if value.contains([' ', '\t', '"']) {
            format!("\"{}\"", value.replace('"', "\\\""))
        } else {
            value.to_owned()
        }
    }
    let mut parts = Vec::new();
    if let Some((prog, prefix)) = wrapper_parts(plan) {
        parts.push(quote(&prog));
        parts.extend(prefix.iter().map(|arg| quote(arg)));
    }
    parts.push(quote(&plan.java_executable.to_string_lossy()));
    parts.extend(
        crate::jvm_guard::filter_unsupported_jvm_args_ref(plan.java_major, &plan.jvm_args)
            .iter()
            .map(|arg| quote(arg)),
    );
    if !plan.classpath.is_empty() {
        parts.push("-cp".to_owned());
        parts.push(quote(&plan.classpath));
    }
    parts.push(quote(&plan.main_class));
    parts.extend(plan.game_args.iter().map(|arg| quote(arg)));
    format!(
        "cd {} && {}",
        quote(&plan.work_dir.to_string_lossy()),
        parts.join(" ")
    )
}

/// Spawns the game, streams stdout/stderr lines through `events`, then returns
/// the exit status. Pump tasks outlive `wait` only until both pipes close.
pub async fn run(
    plan: LaunchPlan,
    events: mpsc::Sender<LaunchEvent>,
) -> Result<ExitStatus, LaunchError> {
    let mut cmd = build_command(&plan);
    let inherit_terminal = plan.show_terminal_on_launch && cfg!(windows);
    cmd.stdin(std::process::Stdio::null());
    if inherit_terminal {
        // A visible game console must own stdout/stderr to show game logs.
        cmd.stdout(std::process::Stdio::inherit())
            .stderr(std::process::Stdio::inherit());
    } else {
        // Default: keep pipes so the Console Drawer receives 100% live output.
        cmd.stdout(std::process::Stdio::piped())
            .stderr(std::process::Stdio::piped());
    }
    let spawn_started = std::time::Instant::now();
    let exec_label = wrapper_parts(&plan)
        .map(|(prog, _)| prog)
        .unwrap_or_else(|| plan.java_executable.display().to_string());
    let mut child = cmd.spawn().map_err(|e| LaunchError::Spawn {
        executable: exec_label,
        source: e,
    })?;
    let spawn_ms = spawn_started.elapsed().as_millis() as u64;

    // expose the child pid so hosts (desktop UI) can kill the process tree
    if let Some(pid) = child.id() {
        let _ = events.send(LaunchEvent::Started(pid)).await;
    }
    // Timing follows the pid: existing consumers expect `Started` to lead the
    // stream, while diagnostics still get the exact spawn duration.
    let _ = events.send(LaunchEvent::Phase("spawn", spawn_ms)).await;

    let stdout = child.stdout.take().map(BufReader::new);
    let stderr = child.stderr.take().map(BufReader::new);
    let stdout_tx = events.clone();
    let stdout_pump = stdout.map(|reader| {
        let tx = stdout_tx;
        async move {
            let mut lines = reader.lines();
            while let Ok(Some(line)) = lines.next_line().await {
                if tx.send(LaunchEvent::Stdout(line)).await.is_err() {
                    break;
                }
            }
        }
    });
    let stderr_pump = stderr.map(|reader| {
        let tx = events;
        async move {
            let mut lines = reader.lines();
            while let Ok(Some(line)) = lines.next_line().await {
                if tx.send(LaunchEvent::Stderr(line)).await.is_err() {
                    break;
                }
            }
        }
    });
    tokio::spawn(async move {
        if let Some(task) = stdout_pump {
            task.await;
        }
        if let Some(task) = stderr_pump {
            task.await;
        }
    });
    child.wait().await.map_err(LaunchError::Wait)
}

#[cfg(test)]
mod common_tests {
    use super::*;

    #[test]
    fn creation_flags_match_terminal_preference() {
        assert_eq!(creation_flags(false), CREATE_NO_WINDOW);
        assert_eq!(creation_flags(true), CREATE_NEW_CONSOLE);
        assert_eq!(creation_flags(true) & CREATE_NO_WINDOW, 0);
        assert_ne!(creation_flags(true), CREATE_NO_WINDOW);
    }

    #[test]
    fn wrapper_command_and_env_apply_to_build_command() {
        let plan = LaunchPlan {
            java_executable: "/usr/bin/java".into(),
            java_major: 21,
            show_terminal_on_launch: false,
            jvm_args: vec!["-Xmx2G".into()],
            classpath: String::new(),
            main_class: "net.minecraft.client.main.Main".into(),
            game_args: vec!["--width".into(), "1280".into()],
            work_dir: std::env::temp_dir(),
            env: HashMap::from([("MESA_GL".into(), "4.6".into())]),
            wrapper_command: Some("gamemoderun --flag".into()),
        };
        let cmd = build_command(&plan);
        let std_cmd = cmd.as_std();
        assert_eq!(std_cmd.get_program(), "gamemoderun");
        let argv: Vec<String> = std_cmd
            .get_args()
            .map(|a| a.to_string_lossy().into_owned())
            .collect();
        assert_eq!(
            argv,
            vec![
                "--flag",
                "/usr/bin/java",
                "-Xmx2G",
                "net.minecraft.client.main.Main",
                "--width",
                "1280",
            ]
        );
        assert!(command_line(&plan).contains("gamemoderun --flag /usr/bin/java"));
    }
}

#[cfg(test)]
#[cfg(not(windows))]
mod tests {
    use super::*;

    #[tokio::test]
    async fn streams_stdout_stderr_and_exit_status() {
        let (tx, mut rx) = mpsc::channel(64);
        let plan = LaunchPlan {
            java_executable: "/bin/sh".into(),
            java_major: 0,
            show_terminal_on_launch: false,
            jvm_args: vec![],
            classpath: String::new(),
            main_class: "-c".into(),
            game_args: vec!["echo twilight-out; echo twilight-err 1>&2".into()],
            work_dir: std::env::temp_dir(),
            env: HashMap::new(),
            wrapper_command: None,
        };
        let status = run(plan, tx).await.unwrap();
        assert!(status.success());

        let mut out = Vec::new();
        while let Some(event) = rx.recv().await {
            out.push(event);
        }
        assert!(
            matches!(out.first(), Some(LaunchEvent::Started(_))),
            "a successful spawn leads with its pid"
        );
        assert!(out.contains(&LaunchEvent::Stdout("twilight-out".into())));
        assert!(out.contains(&LaunchEvent::Stderr("twilight-err".into())));
        assert!(
            out.iter()
                .any(|event| matches!(event, LaunchEvent::Phase("spawn", _))),
            "spawn timing must be reported after the pid"
        );
    }

    #[test]
    fn command_argv_emits_classpath_then_main_class() {
        let with_cp = LaunchPlan {
            java_executable: "/usr/bin/java".into(),
            java_major: 0,
            show_terminal_on_launch: false,
            jvm_args: vec!["-Xms128M".into()],
            classpath: "/a:/b".into(),
            main_class: "net.minecraft.client.main.Main".into(),
            game_args: vec!["--fullscreen".into()],
            work_dir: std::env::temp_dir(),
            env: HashMap::new(),
            wrapper_command: None,
        };
        let argv: Vec<String> = build_command(&with_cp)
            .as_std()
            .get_args()
            .map(|a| a.to_string_lossy().to_string())
            .collect();
        assert_eq!(
            argv,
            vec![
                "-Xms128M",
                "-cp",
                "/a:/b",
                "net.minecraft.client.main.Main",
                "--fullscreen"
            ]
        );

        let mut without_cp = with_cp;
        without_cp.classpath = String::new();
        let argv: Vec<String> = build_command(&without_cp)
            .as_std()
            .get_args()
            .map(|a| a.to_string_lossy().to_string())
            .collect();
        assert!(
            argv.iter().all(|arg| arg != "-cp"),
            "no stray -cp when classpath empty"
        );
    }

    #[tokio::test]
    async fn missing_executable_is_an_error() {
        let (tx, _rx) = mpsc::channel(64);
        let plan = LaunchPlan {
            java_executable: "/definitely/missing/java".into(),
            ..Default::default()
        };
        let err = run(plan, tx).await.unwrap_err();
        assert!(matches!(err, LaunchError::Spawn { .. }));
    }
}
