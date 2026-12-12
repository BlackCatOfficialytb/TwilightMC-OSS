//! JVM-flag compatibility guard.
//!
//! Launch recipes (vanilla manifests, Prism component patches, loader
//! profiles, per-instance `JvmArgs`, GC presets) may inject flags the *actual*
//! selected Java does not understand. The classic failure is
//! `Unrecognized VM option 'UseBASE64Intrinsics' -> Could not create the Java
//! Virtual Machine`, which kills the game before it starts.
//!
//! [`filter_unsupported_jvm_args`] drops flags that would be rejected by the
//! resolved Java major. Two rules:
//!
//! 1. **Removed flags** disappear when the major is at or past their removal.
//!    `-XX:-UseBASE64Intrinsics` / `-XX:+UseBASE64Intrinsics` existed on Java 8
//!    but `UseBASE64Intrinsics` was removed in JDK 9, so it is dropped on
//!    every major (and, being a no-op perf hint, omitting it can never break
//!    startup).
//! 2. **JDK 11+ flags** are never handed to Java 8. `java_major == 0` (probe
//!    failed) is treated as unknown and conservatively filters nothing except
//!    removed `UseBASE64Intrinsics`.
//!
//! GC-specific filtering already lives in [`crate::gc`]; this guard is a
//! final safety net. The requirement is explicit: **Java 8 never receives
//! JDK 11+ flags.**

/// `-XX` flag name -> minimum Java major that recognizes it (inclusive).
/// Only flags known to be fatal on old JVMs are listed; everything else
/// passes through untouched. (GC preset emission is gated separately.)
const MIN_JAVA: &[(&str, i32)] = &[
    // ZGC: introduced JDK 11 (generational JDK 21+; `ZGenerational` 15+)
    ("UseZGC", 11),
    ("ZGenerational", 15),
    // Shenandoah: not in stock OpenJDK 8/11; available 12+ (15+ stable)
    ("UseShenandoahGC", 12),
    ("ShenandoahGCMode", 12),
    // JEP 341 compact object headers (JDK 12+ experimental; reintroduced 24)
    ("UseCompactObjectHeaders", 12),
    // CDS dynamic archiving / app CDS JDK 10/11+
    ("ArchiveClassesAtExit", 11),
    ("SharedArchiveFile", 10),
    // string dedup requires G1 which is standard 9+; safe on 8 too, keep
];

/// `-XX` flag name -> Java major where it was removed (drop when >= removal).
const REMOVED_IN: &[(&str, i32)] = &[
    // `UseBASE64Intrinsics` (JDK 8) was removed in JDK 9.
    ("UseBASE64Intrinsics", 9),
    // CMS / ParNew removed across JDK 9-14; never valid on modern JDKs.
    ("UseParNewGC", 10),
    ("UseConcMarkSweepGC", 14),
    ("UseParallelOldGC", 14),
    ("CMSInitiatingOccupancyFraction", 14),
    ("UseCMSInitiatingOccupancyOnly", 14),
    // `UseJVMCICompiler` renamed/removed in JDK 11+ Graal builds; withhold on 8
    ("UseJVMCICompiler", 9),
];

/// Java 8 boolean intrinsic toggle that must never reach a JVM that lacks it.
const BASE64_INTRINSICS: &str = "UseBASE64Intrinsics";

fn xx_flag_name(arg: &str) -> Option<&str> {
    let arg = arg.trim();
    let body = arg.strip_prefix("-XX:")?;
    // `-XX:+Flag`, `-XX:-Flag`, `-XX:Flag=value`
    let body = body.strip_prefix(['+', '-']).unwrap_or(body);
    let name = body.split('=').next().unwrap_or(body);
    Some(name)
}

/// Filters `args`, removing `-XX` flags the resolved `java_major` cannot
/// honor. `java_major <= 8` (known Java 8) never receives JDK 11+ flags;
/// removed-in-later-JDK flags (`UseBASE64Intrinsics`) are dropped on majors
/// past their removal; unknown major `0` only drops `UseBASE64Intrinsics`.
/// Non-`-XX` arguments and `-X`/`-D`/standard flags always pass through.
pub fn filter_unsupported_jvm_args(java_major: i32, args: Vec<String>) -> Vec<String> {
    args.into_iter()
        .filter(|arg| is_supported_flag(java_major, arg))
        .collect()
}

/// Borrowed variant for filtering a `&[String]`.
pub fn filter_unsupported_jvm_args_ref(java_major: i32, args: &[String]) -> Vec<String> {
    args.iter()
        .filter(|arg| is_supported_flag(java_major, arg))
        .cloned()
        .collect()
}

fn is_supported_flag(java_major: i32, arg: &str) -> bool {
    let Some(name) = xx_flag_name(arg) else {
        return true; // not a -XX flag: never filtered
    };

    // `UseBASE64Intrinsics` is a no-op perf hint; on JDK 9+ it is fatal
    // (`Unrecognized VM option`). Drop it everywhere — on Java 8 it is
    // harmless to omit, and no version in our support matrix requires it.
    if name == BASE64_INTRINSICS {
        return false;
    }

    // Removed flags on majors past removal.
    for (flag, removed_in) in REMOVED_IN {
        if name == *flag && java_major >= *removed_in {
            return false;
        }
    }

    // Known-minimum filtering applies whenever the major is known.
    if java_major != 0 {
        for (flag, min_java) in MIN_JAVA {
            if name == *flag && java_major < *min_java {
                return false;
            }
        }
    }

    true
}

#[cfg(test)]
mod tests {
    use super::*;

    fn v(args: &[&str]) -> Vec<String> {
        args.iter().map(|s| s.to_string()).collect()
    }

    #[test]
    fn java8_never_receives_base64_intrinsics_or_jdk11_flags() {
        let args = v(&[
            "-XX:-UseBASE64Intrinsics",
            "-XX:+UseBASE64Intrinsics",
            "-XX:+UseZGC",
            "-XX:+UseShenandoahGC",
            "-XX:+ZGenerational",
            "-XX:+UseG1GC",
            "-XX:MaxGCPauseMillis=200",
            "-XX:+UnlockExperimentalVMOptions",
            "-Xmx2G",
            "-Dfabric.gameVersion=1.8.9",
        ]);
        let out = filter_unsupported_jvm_args(8, args);
        assert_eq!(
            out,
            v(&[
                "-XX:+UseG1GC",
                "-XX:MaxGCPauseMillis=200",
                "-XX:+UnlockExperimentalVMOptions",
                "-Xmx2G",
                "-Dfabric.gameVersion=1.8.9"
            ])
        );
    }

    #[test]
    fn base64_intrinsics_dropped_on_modern_jdk_too() {
        // The live `Unrecognized VM option 'UseBASE64Intrinsics'` crash:
        // Polyfrost injects `-XX:-UseBASE64Intrinsics`, JDK 25 rejects it.
        let out = filter_unsupported_jvm_args(25, v(&["-XX:-UseBASE64Intrinsics", "-Xmx4G"]));
        assert_eq!(out, v(&["-Xmx4G"]));
    }

    #[test]
    fn java8_keeps_valid_java8_flags() {
        let out = filter_unsupported_jvm_args(
            8,
            v(&[
                "-XX:+UseG1GC",
                "-XX:MaxGCPauseMillis=200",
                "-XX:+UseStringDeduplication",
            ]),
        );
        assert!(out.contains(&"-XX:+UseStringDeduplication".to_owned()));
        assert!(out.contains(&"-XX:+UseG1GC".to_owned()));
    }

    #[test]
    fn unknown_major_only_drops_base64_intrinsics() {
        let out = filter_unsupported_jvm_args(
            0,
            v(&["-XX:-UseBASE64Intrinsics", "-XX:+UseZGC", "-Xmx1G"]),
        );
        assert_eq!(out, v(&["-XX:+UseZGC", "-Xmx1G"]));
    }
}
