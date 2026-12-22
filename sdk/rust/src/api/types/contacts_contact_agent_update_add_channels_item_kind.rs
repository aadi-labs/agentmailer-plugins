pub use crate::prelude::*;

#[non_exhaustive]
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum ContactAgentUpdateAddChannelsItemKind {
    Email,
    A2AHandle,
    A2ACardUrl,
    /// This variant is used for forward compatibility.
    /// If the server sends a value not recognized by the current SDK version,
    /// it will be captured here with the raw string value.
    __Unknown(String),
}
impl Serialize for ContactAgentUpdateAddChannelsItemKind {
    fn serialize<S: serde::Serializer>(&self, serializer: S) -> Result<S::Ok, S::Error> {
        match self {
            Self::Email => serializer.serialize_str("email"),
            Self::A2AHandle => serializer.serialize_str("a2a_handle"),
            Self::A2ACardUrl => serializer.serialize_str("a2a_card_url"),
            Self::__Unknown(val) => serializer.serialize_str(val),
        }
    }
}

impl<'de> Deserialize<'de> for ContactAgentUpdateAddChannelsItemKind {
    fn deserialize<D: serde::Deserializer<'de>>(deserializer: D) -> Result<Self, D::Error> {
        let value = String::deserialize(deserializer)?;
        match value.as_str() {
            "email" => Ok(Self::Email),
            "a2a_handle" => Ok(Self::A2AHandle),
            "a2a_card_url" => Ok(Self::A2ACardUrl),
            _ => Ok(Self::__Unknown(value)),
        }
    }
}

impl fmt::Display for ContactAgentUpdateAddChannelsItemKind {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Email => write!(f, "email"),
            Self::A2AHandle => write!(f, "a2a_handle"),
            Self::A2ACardUrl => write!(f, "a2a_card_url"),
            Self::__Unknown(val) => write!(f, "{}", val),
        }
    }
}
