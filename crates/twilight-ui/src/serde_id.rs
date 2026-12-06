//! Serde helper: an IPC id field that tolerates a JSON integer or a string.
//!
//! Modrinth ids are strings; CurseForge ids are numbers. Commands that accept
//! either (mod queue rows, pack items, numeric project ids) deserialize
//! through this so `invalid type: integer 1154099, expected a string` can
//! never reach the user.

use serde::{Deserialize, Deserializer, Serialize};

/// A string id that also accepts a JSON integer (`u64`/`i64`) and normalizes
/// it to its canonical decimal string form.
#[derive(Debug, Clone, PartialEq, Eq, Hash, Serialize)]
#[serde(transparent)]
pub struct StringOrInt(pub String);

impl StringOrInt {
    pub fn as_str(&self) -> &str {
        &self.0
    }

    pub fn into_string(self) -> String {
        self.0
    }
}

impl From<StringOrInt> for String {
    fn from(value: StringOrInt) -> Self {
        value.0
    }
}

impl std::fmt::Display for StringOrInt {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(&self.0)
    }
}

impl<'de> Deserialize<'de> for StringOrInt {
    fn deserialize<D>(deserializer: D) -> Result<Self, D::Error>
    where
        D: Deserializer<'de>,
    {
        #[derive(Deserialize)]
        #[serde(untagged)]
        enum Raw {
            Str(String),
            U64(u64),
            I64(i64),
            // a number passed as a string stays untouched; a float is rejected
            F64(f64),
        }
        match Raw::deserialize(deserializer)? {
            Raw::Str(s) => Ok(StringOrInt(s)),
            Raw::U64(n) => Ok(StringOrInt(n.to_string())),
            Raw::I64(n) => Ok(StringOrInt(n.to_string())),
            Raw::F64(n) => {
                if n.is_finite() && n.fract() == 0.0 {
                    Ok(StringOrInt(format!("{}", n as i64)))
                } else {
                    Err(serde::de::Error::custom(format!("invalid numeric id {n}")))
                }
            }
        }
    }
}

/// `#[serde(deserialize_with = ...)]` form for a required `String` field that
/// also tolerates a bare integer.
pub fn string_or_int_required<'de, D>(deserializer: D) -> Result<String, D::Error>
where
    D: Deserializer<'de>,
{
    Ok(StringOrInt::deserialize(deserializer)?.into_string())
}

/// `Option<String>`-style field that also tolerates a bare integer.
pub fn string_or_int_opt<'de, D>(deserializer: D) -> Result<Option<String>, D::Error>
where
    D: Deserializer<'de>,
{
    #[derive(Deserialize)]
    #[serde(untagged)]
    enum Raw {
        Str(String),
        U64(u64),
        I64(i64),
    }
    Ok(match Option::<Raw>::deserialize(deserializer)? {
        None => None,
        Some(Raw::Str(s)) => Some(s),
        Some(Raw::U64(n)) => Some(n.to_string()),
        Some(Raw::I64(n)) => Some(n.to_string()),
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn accepts_integer_and_string_ids() {
        let from_int: StringOrInt = serde_json::from_str("1154099").unwrap();
        assert_eq!(from_int.as_str(), "1154099");
        let from_str: StringOrInt = serde_json::from_str("\"1154099\"").unwrap();
        assert_eq!(from_str, from_int);
        let modrinth: StringOrInt = serde_json::from_str("\"AANobbMI\"").unwrap();
        assert_eq!(modrinth.as_str(), "AANobbMI");
        let negative: StringOrInt = serde_json::from_str("-3").unwrap();
        assert_eq!(negative.as_str(), "-3");
    }

    #[test]
    fn rejects_fractional_ids() {
        assert!(serde_json::from_str::<StringOrInt>("1.5").is_err());
    }
}
