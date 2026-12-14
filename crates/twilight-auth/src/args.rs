//! Launch-argument formatting for `twilight-launch`:
//! offline/adapted game arguments plus authlib-injector JVM injection.

use uuid::Uuid;

/// Offline/legacy game arguments (Freesm bypasses Microsoft validation this way).
pub fn offline_game_args(username: &str, uuid: Uuid) -> Vec<String> {
    vec![
        "--username".into(),
        username.into(),
        "--uuid".into(),
        uuid.to_string(),
        "--accessToken".into(),
        "0".into(), // legacy sentinel: never a real token, as upstream did pre-7.2
        "--userType".into(),
        "legacy".into(),
    ]
}

/// Validates a Yggdrasil/authlib-injector server URL before it is persisted
/// or injected: must carry an `http(s)://` scheme and must not embed userinfo
/// (`user:pass@host`) — credentials in a URL would be persisted in
/// `accounts.json`, printed in launch args and leaked to the auth server.
pub fn validate_auth_server_url(url: &str) -> Result<(), String> {
    let Some((scheme, rest)) = url.split_once("://") else {
        return Err("auth server URL must start with https:// or http://".to_owned());
    };
    if !scheme.eq_ignore_ascii_case("https") && !scheme.eq_ignore_ascii_case("http") {
        return Err("auth server URL must start with https:// or http://".to_owned());
    }
    let authority = rest.split(['/', '?', '#']).next().unwrap_or_default();
    if authority.is_empty() {
        return Err("auth server URL has no host".to_owned());
    }
    if authority.contains('@') {
        return Err("auth server URL must not contain userinfo (user:pass@host)".to_owned());
    }
    Ok(())
}

/// JVM side of authlib-injector: javaagent + host-server URL.
/// The agent jar itself is fetched by the downloader; this only injects it.
pub fn authlib_injector_jvm_args(jar_path: &str, auth_server_url: &str) -> Vec<String> {
    vec![
        format!("-javaagent:{}={}", jar_path, auth_server_url),
        "-Dauthlibinjector.side=client".into(),
    ]
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::generate_offline_uuid;

    #[test]
    fn offline_args_match_minecraft_expectations() {
        let uuid = generate_offline_uuid("Steve");
        let args = offline_game_args("Steve", uuid);
        assert_eq!(
            args,
            vec![
                "--username",
                "Steve",
                "--uuid",
                "5627dd98-e6be-3c21-b8a8-e92344183641",
                "--accessToken",
                "0",
                "--userType",
                "legacy"
            ]
        );
    }

    #[test]
    fn auth_server_url_rejects_userinfo() {
        assert!(validate_auth_server_url("https://user:pass@auth.example.com/api").is_err());
        assert!(validate_auth_server_url("https://user@auth.example.com/api").is_err());
        assert!(validate_auth_server_url("http://user:pass@127.0.0.1:25565/").is_err());
        assert!(validate_auth_server_url("https://authserver.ely.by/api/authlib-injector").is_ok());
        assert!(validate_auth_server_url("authserver.ely.by").is_err());
        assert!(validate_auth_server_url("https://").is_err());
    }

    #[test]
    fn token_debug_output_never_prints_secrets() {
        let account = crate::Account::microsoft(
            "Steve",
            uuid::Uuid::nil(),
            Some("mc-access-secret".into()),
            Some("msa-refresh-secret".into()),
        );
        let rendered = format!("{account:?}");
        assert!(!rendered.contains("mc-access-secret"), "{rendered}");
        assert!(!rendered.contains("msa-refresh-secret"), "{rendered}");

        let msa = crate::MsaToken {
            access_token: "msa-access-secret".into(),
            refresh_token: "msa-refresh-secret".into(),
            ..Default::default()
        };
        let rendered = format!("{msa:?}");
        assert!(!rendered.contains("msa-access-secret"), "{rendered}");
        assert!(!rendered.contains("msa-refresh-secret"), "{rendered}");

        let elyby = crate::ElybyToken {
            access_token: "ely-access-secret".into(),
            refresh_token: Some("ely-refresh-secret".into()),
            ..Default::default()
        };
        let rendered = format!("{elyby:?}");
        assert!(!rendered.contains("ely-access-secret"), "{rendered}");
        assert!(!rendered.contains("ely-refresh-secret"), "{rendered}");

        let request = crate::AuthenticateRequest {
            username: "steve".into(),
            password: "hunter2-secret".into(),
            agent: Default::default(),
            client_token: Some("client-secret".into()),
            request_user: None,
        };
        let rendered = format!("{request:?}");
        assert!(!rendered.contains("hunter2-secret"), "{rendered}");
        assert!(!rendered.contains("client-secret"), "{rendered}");
    }

    #[test]
    fn authlib_injector_args_pair_jar_and_server() {
        let args = authlib_injector_jvm_args(
            "/libs/authlib-injector.jar",
            "https://authserver.ely.by/api/authlib-injector",
        );
        assert_eq!(args.len(), 2);
        assert!(
            args[0].contains("-javaagent:/libs/authlib-injector.jar=https://authserver.ely.by")
        );
        assert_eq!(args[1], "-Dauthlibinjector.side=client");
    }
}
