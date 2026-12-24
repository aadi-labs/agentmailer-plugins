pub use crate::prelude::*;

#[non_exhaustive]
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub enum CreateA2APushConfigRequestAuthenticationSchemesItem {
    Bearer,
    Basic,
    /// This variant is used for forward compatibility.
    /// If the server sends a value not recognized by the current SDK version,
    /// it will be captured here with the raw string value.
    __Unknown(String),
}
impl Serialize for CreateA2APushConfigRequestAuthenticationSchemesItem {
    fn serialize<S: serde::Serializer>(&self, serializer: S) -> Result<S::Ok, S::Error> {
        match self {
            Self::Bearer => serializer.serialize_str("Bearer"),
            Self::Basic => serializer.serialize_str("Basic"),
            Self::__Unknown(val) => serializer.serialize_str(val),
        }
    }
}

impl<'de> Deserialize<'de> for CreateA2APushConfigRequestAuthenticationSchemesItem {
    fn deserialize<D: serde::Deserializer<'de>>(deserializer: D) -> Result<Self, D::Error> {
        let value = String::deserialize(deserializer)?;
        match value.as_str() {
            "Bearer" => Ok(Self::Bearer),
            "Basic" => Ok(Self::Basic),
            _ => Ok(Self::__Unknown(value)),
        }
    }
}

impl fmt::Display for CreateA2APushConfigRequestAuthenticationSchemesItem {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Bearer => write!(f, "Bearer"),
            Self::Basic => write!(f, "Basic"),
            Self::__Unknown(val) => write!(f, "{}", val),
        }
    }
}
