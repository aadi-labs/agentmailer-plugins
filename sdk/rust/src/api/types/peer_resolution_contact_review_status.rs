pub use crate::prelude::*;

#[non_exhaustive]
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum PeerResolutionContactReviewStatus {
    Unreviewed,
    Confirmed,
    Dismissed,
    /// This variant is used for forward compatibility.
    /// If the server sends a value not recognized by the current SDK version,
    /// it will be captured here with the raw string value.
    __Unknown(String),
}
impl Serialize for PeerResolutionContactReviewStatus {
    fn serialize<S: serde::Serializer>(&self, serializer: S) -> Result<S::Ok, S::Error> {
        match self {
            Self::Unreviewed => serializer.serialize_str("unreviewed"),
            Self::Confirmed => serializer.serialize_str("confirmed"),
            Self::Dismissed => serializer.serialize_str("dismissed"),
            Self::__Unknown(val) => serializer.serialize_str(val),
        }
    }
}

impl<'de> Deserialize<'de> for PeerResolutionContactReviewStatus {
    fn deserialize<D: serde::Deserializer<'de>>(deserializer: D) -> Result<Self, D::Error> {
        let value = String::deserialize(deserializer)?;
        match value.as_str() {
            "unreviewed" => Ok(Self::Unreviewed),
            "confirmed" => Ok(Self::Confirmed),
            "dismissed" => Ok(Self::Dismissed),
            _ => Ok(Self::__Unknown(value)),
        }
    }
}

impl fmt::Display for PeerResolutionContactReviewStatus {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Unreviewed => write!(f, "unreviewed"),
            Self::Confirmed => write!(f, "confirmed"),
            Self::Dismissed => write!(f, "dismissed"),
            Self::__Unknown(val) => write!(f, "{}", val),
        }
    }
}
