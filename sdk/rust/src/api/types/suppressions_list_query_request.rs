pub use crate::prelude::*;

/// Query parameters for list
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct SuppressionsListQueryRequest {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub reason: Option<ListSuppressionsRequestReason>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub query: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub limit: Option<i64>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub cursor: Option<String>,
}

impl SuppressionsListQueryRequest {
    pub fn builder() -> SuppressionsListQueryRequestBuilder {
        <SuppressionsListQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct SuppressionsListQueryRequestBuilder {
    reason: Option<ListSuppressionsRequestReason>,
    query: Option<String>,
    limit: Option<i64>,
    cursor: Option<String>,
}

impl SuppressionsListQueryRequestBuilder {
    pub fn reason(mut self, value: ListSuppressionsRequestReason) -> Self {
        self.reason = Some(value);
        self
    }

    pub fn query(mut self, value: impl Into<String>) -> Self {
        self.query = Some(value.into());
        self
    }

    pub fn limit(mut self, value: i64) -> Self {
        self.limit = Some(value);
        self
    }

    pub fn cursor(mut self, value: impl Into<String>) -> Self {
        self.cursor = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`SuppressionsListQueryRequest`].
    pub fn build(self) -> Result<SuppressionsListQueryRequest, BuildError> {
        Ok(SuppressionsListQueryRequest {
            reason: self.reason,
            query: self.query,
            limit: self.limit,
            cursor: self.cursor,
        })
    }
}
