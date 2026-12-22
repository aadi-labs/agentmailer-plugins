pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct DraftSend {
    #[serde(rename = "expectedVersion")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub expected_version: Option<i64>,
}

impl DraftSend {
    pub fn builder() -> DraftSendBuilder {
        <DraftSendBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct DraftSendBuilder {
    expected_version: Option<i64>,
}

impl DraftSendBuilder {
    pub fn expected_version(mut self, value: i64) -> Self {
        self.expected_version = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`DraftSend`].
    pub fn build(self) -> Result<DraftSend, BuildError> {
        Ok(DraftSend {
            expected_version: self.expected_version,
        })
    }
}
