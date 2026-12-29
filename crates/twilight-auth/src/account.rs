use std::path::Path;

use serde::{Deserialize, Serialize};

use crate::error::AuthError;
use crate::off_uuid::generate_offline_uuid;

/// The canonical Ely.by authlib-injector endpoint. Ely.by is a first-class
/// account type (never a hand-typed "custom" server), so the URL lives here.
pub const ELYBY_AUTH_SERVER: &str = "https://authserver.ely.by/api/authlib-injector";

/// Which backend an account authenticates against.
#[derive(Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(tag = "type", rename_all = "snake_case")]
pub enum AccountType {
    /// No network validation: play as `username` with an offline v3 UUID.
    Offline,
    /// Microsoft (MSA) account; token refresh is handled by the auth flow crate.
    Microsoft,
    /// Ely.by account: Yggdrasil credentials exchange, always launched with
    /// authlib-injector aimed at [`ELYBY_AUTH_SERVER`].
    ElyBy,
    /// authlib-injector backed custom Yggdrasil server (anything but Ely.by).
    CustomYggdrasil { auth_server_url: String },
}

impl std::fmt::Debug for AccountType {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            AccountType::Offline => f.write_str("Offline"),
            AccountType::Microsoft => f.write_str("Microsoft"),
            AccountType::ElyBy => f.write_str("ElyBy"),
            // The URL may embed userinfo credentials; never print it verbatim.
            AccountType::CustomYggdrasil { .. } => f.write_str("CustomYggdrasil { .. }"),
        }
    }
}

impl AccountType {
    /// The authlib-injector server this account must launch through, when any.
    pub fn authlib_server(&self) -> Option<&str> {
        match self {
            AccountType::ElyBy => Some(ELYBY_AUTH_SERVER),
            AccountType::CustomYggdrasil { auth_server_url } => Some(auth_server_url),
            _ => None,
        }
    }
}

#[derive(Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Account {
    pub id: String,
    pub username: String,
    pub uuid: uuid::Uuid,
    pub account_type: AccountType,
    pub access_token: Option<String>,
    /// OAuth2 refresh token (Microsoft MSA and Ely.by accounts; `None` =
    /// re-run the sign-in flow to renew).
    #[serde(default)]
    pub refresh_token: Option<String>,
    /// Optional skin texture: local PNG path or https URL (for the 3D viewer).
    #[serde(default)]
    pub skin: Option<String>,
    /// Optional cape texture: local PNG path or https URL.
    #[serde(default)]
    pub cape: Option<String>,
    /// Skin arm model: `"slim"` (Alex) or `"classic"` (Steve); `None` =
    /// auto-detect from the texture.
    #[serde(default)]
    pub model: Option<String>,
}

impl std::fmt::Debug for Account {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.debug_struct("Account")
            .field("id", &self.id)
            .field("username", &self.username)
            .field("uuid", &self.uuid)
            .field("account_type", &self.account_type)
            .field(
                "access_token",
                &self.access_token.as_ref().map(|_| "<redacted>"),
            )
            .field(
                "refresh_token",
                &self.refresh_token.as_ref().map(|_| "<redacted>"),
            )
            .field("skin", &self.skin)
            .field("cape", &self.cape)
            .field("model", &self.model)
            .finish()
    }
}

impl Account {
    /// Offline account: generated UUID, sentinel token. No online validation required.
    pub fn offline(username: impl Into<String>) -> Self {
        let username = username.into();
        Account {
            id: username.clone(),
            username: username.clone(),
            uuid: generate_offline_uuid(&username),
            account_type: AccountType::Offline,
            access_token: None,
            refresh_token: None,
            skin: None,
            cape: None,
            model: None,
        }
    }

    /// Custom Yggdrasil (Ely.by et al.) account.
    pub fn custom_yggdrasil(
        username: impl Into<String>,
        server_url: impl Into<String>,
        access_token: Option<String>,
    ) -> Self {
        let username = username.into();
        let server_url = server_url.into();
        let uuid = generate_offline_uuid(&username);
        Account {
            id: format!("{username}@{}", host_of(&server_url)),
            username,
            uuid,
            account_type: AccountType::CustomYggdrasil {
                auth_server_url: server_url,
            },
            access_token,
            refresh_token: None,
            skin: None,
            cape: None,
            model: None,
        }
    }

    /// Signed-in Ely.by account: the server-assigned profile UUID and the
    /// Yggdrasil `accessToken` come straight from the authenticate response.
    pub fn elyby(
        username: impl Into<String>,
        uuid: uuid::Uuid,
        access_token: Option<String>,
    ) -> Self {
        let username = username.into();
        Account {
            id: format!("{username}@ely.by"),
            username,
            uuid,
            account_type: AccountType::ElyBy,
            access_token,
            refresh_token: None,
            skin: None,
            cape: None,
            model: None,
        }
    }

    /// Signed-in Microsoft account (device-flow result); `refresh_token`
    /// keeps the account renewable without re-running the flow.
    pub fn microsoft(
        username: impl Into<String>,
        uuid: uuid::Uuid,
        access_token: Option<String>,
        refresh_token: Option<String>,
    ) -> Self {
        let username = username.into();
        Account {
            id: username.clone(),
            username,
            uuid,
            account_type: AccountType::Microsoft,
            access_token,
            refresh_token,
            skin: None,
            cape: None,
            model: None,
        }
    }

    /// Builder-style cosmetics attach: local PNG path or https URL each.
    pub fn with_textures(mut self, skin: Option<String>, cape: Option<String>) -> Self {
        self.skin = skin.filter(|s| !s.trim().is_empty());
        self.cape = cape.filter(|c| !c.trim().is_empty());
        self
    }

    /// Builder-style model attach: `"slim"` (Alex arms) / `"classic"`
    /// (Steve); `None` or viewer sentinels (`auto-detect`) keep auto-detect.
    pub fn with_model(mut self, model: Option<String>) -> Self {
        self.model = model
            .map(|m| m.trim().to_owned())
            .filter(|m| !m.is_empty() && !m.eq_ignore_ascii_case("auto-detect"));
        self
    }

    /// Online validation required (Microsoft, Ely.by) = true; offline/custom
    /// = false. Freesm's launcher skips the Microsoft login steps for these
    /// account types; Ely.by is validated by authlib-injector at runtime.
    pub fn requires_online_validation(&self) -> bool {
        matches!(
            self.account_type,
            AccountType::Microsoft | AccountType::ElyBy
        )
    }

    /// `--userType` for the game process: `mojang` for real session-token
    /// accounts (Microsoft, Ely.by), `legacy` for offline/custom.
    pub fn user_type(&self) -> &'static str {
        if self.requires_online_validation() {
            "mojang"
        } else {
            "legacy"
        }
    }

    /// authlib-injector server URL for launch injection, if this account needs
    /// one (Ely.by always, custom Yggdrasil servers when configured).
    pub fn authlib_server(&self) -> Option<&str> {
        self.account_type.authlib_server()
    }
}

/// Hostname for id disambiguation; falls back to the raw URL when it cannot be parsed.
fn host_of(url: &str) -> String {
    let remainder = match url.split_once("://") {
        Some((_, rest)) => rest,
        None => url,
    };
    remainder.split('/').next().unwrap_or(remainder).to_owned()
}

/// Persisted account list (small `accounts.json`-style store).
#[derive(Debug, Clone, Default, PartialEq, Serialize, Deserialize)]
pub struct AccountStore {
    #[serde(default)]
    pub accounts: Vec<Account>,
}

impl AccountStore {
    pub fn add(&mut self, account: Account) {
        self.accounts.push(account);
    }

    /// Finds an account by its canonical id or its UUID string — callers may
    /// pass either form, and legacy stores hold `username@ely.by` ids while
    /// newer ones hold UUIDs.
    pub fn find(&self, id: &str) -> Option<&Account> {
        self.accounts
            .iter()
            .find(|a| a.id == id || a.uuid.to_string() == id)
    }

    /// Loads the store from disk.
    pub async fn load(path: &Path) -> Result<AccountStore, AuthError> {
        let data = tokio::fs::read_to_string(path).await?;
        Ok(serde_json::from_str(&data)?)
    }

    /// Atomically writes the store to disk (temp file + rename).
    pub async fn save(&self, path: &Path) -> Result<(), AuthError> {
        let json = serde_json::to_string_pretty(self)?;
        let tmp = path.with_extension("json.tmp");
        tokio::fs::write(&tmp, json).await?;
        tokio::fs::rename(&tmp, path).await?;
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn offline_account_bypasses_online_validation() {
        let ms: Account = serde_json::from_str(
            r#"{ "id": "x", "username": "x", "uuid": "5627dd98-e6be-3c21-b8a8-e92344183641",
                 "account_type": { "type": "microsoft" }, "access_token": "t" }"#,
        )
        .unwrap();
        let off = Account::offline("Steve");
        assert!(off.account_type == AccountType::Offline);
        assert!(!off.requires_online_validation());
        assert!(ms.requires_online_validation());
        // custom server behaves like offline: no Microsoft step
        let ygg = Account::custom_yggdrasil(
            "Steve",
            "https://authserver.ely.by/api/authlib-injector",
            None,
        );
        assert!(!ygg.requires_online_validation());
        assert!(matches!(
            ygg.account_type,
            AccountType::CustomYggdrasil { ref auth_server_url } if auth_server_url.contains("ely.by")
        ));
        // Microsoft accounts keep the MSA refresh token for later renewal
        let ms = Account::microsoft(
            "Notch",
            uuid::Uuid::nil(),
            Some("mc-access".into()),
            Some("msa-refresh".into()),
        );
        assert!(ms.requires_online_validation());
        assert_eq!(ms.user_type(), "mojang");
        assert_eq!(ms.refresh_token.as_deref(), Some("msa-refresh"));
        // serialized form carries it, and older stores without it load fine
        let json = serde_json::to_string(&ms).unwrap();
        assert!(json.contains("msa-refresh"));
        let legacy: Account =
            serde_json::from_str(&json.replace(r#","refresh_token":"msa-refresh""#, "")).unwrap();
        assert_eq!(legacy.refresh_token, None);
    }

    #[tokio::test]
    async fn store_round_trip_and_atomic_write() {
        let mut store = AccountStore::default();
        store.add(Account::offline("Steve"));
        store.add(Account::custom_yggdrasil(
            "Ely",
            "https://authserver.ely.by/api/authlib-injector",
            Some("tok".into()),
        ));

        static NEXT_TEMP: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
        let seq = NEXT_TEMP.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        let dir = std::env::temp_dir().join(format!(
            "twi-auth-test-{}-{seq}-{}",
            std::process::id(),
            std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .map(|d| d.subsec_nanos())
                .unwrap_or(0)
        ));
        tokio::fs::create_dir_all(&dir).await.unwrap();
        let path = dir.join("accounts.json");
        store.save(&path).await.unwrap();

        let loaded = AccountStore::load(&path).await.unwrap();
        assert_eq!(loaded, store);
        assert_eq!(
            loaded.find("Steve").unwrap().uuid.to_string(),
            "5627dd98-e6be-3c21-b8a8-e92344183641"
        );
        tokio::fs::remove_dir_all(&dir).await.unwrap();
    }

    #[tokio::test]
    async fn missing_store_is_an_io_error() {
        let err = AccountStore::load(Path::new("/definitely/not/a/real/path.json")).await;
        assert!(matches!(err, Err(AuthError::Io(_))));
    }

    #[test]
    fn find_resolves_canonical_id_or_uuid() {
        let uuid = uuid::Uuid::parse_str("5951a9e3-2ea0-41b4-a032-b63284ba3efb").unwrap();
        let mut store = AccountStore::default();
        store.add(Account::elyby("quanvm", uuid, None));
        // exact canonical id
        assert!(store.find("quanvm@ely.by").is_some());
        // the UUID string resolves the same row (id-form tolerance)
        assert!(store.find("5951a9e3-2ea0-41b4-a032-b63284ba3efb").is_some());
        // unknown ids stay unknown
        assert!(store.find("other@ely.by").is_none());
        assert!(store.find("nope").is_none());
    }
}
