pub use crate::prelude::*;

/// Query parameters for getTask
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct GetTaskQueryRequest {
    #[serde(rename = "historyLength")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub history_length: Option<i64>,
}

impl GetTaskQueryRequest {
    pub fn builder() -> GetTaskQueryRequestBuilder {
        <GetTaskQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct GetTaskQueryRequestBuilder {
    history_length: Option<i64>,
}

impl GetTaskQueryRequestBuilder {
    pub fn history_length(mut self, value: i64) -> Self {
        self.history_length = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`GetTaskQueryRequest`].
    pub fn build(self) -> Result<GetTaskQueryRequest, BuildError> {
        Ok(GetTaskQueryRequest {
            history_length: self.history_length,
        })
    }
}
