pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub enum CreateSuppressionRequestReason {
    #[serde(rename = "manual")]
    Manual,
}
impl fmt::Display for CreateSuppressionRequestReason {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        let s = match self {
            Self::Manual => "manual",
        };
        write!(f, "{}", s)
    }
}
