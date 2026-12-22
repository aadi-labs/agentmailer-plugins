pub use crate::prelude::*;

/// Query parameters for listContexts
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ListContextsQueryRequest {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub direction: Option<ListContextsA2ARequestDirection>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub limit: Option<i64>,
    #[serde(rename = "pageToken")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub page_token: Option<String>,
}

impl ListContextsQueryRequest {
    pub fn builder() -> ListContextsQueryRequestBuilder {
        <ListContextsQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ListContextsQueryRequestBuilder {
    direction: Option<ListContextsA2ARequestDirection>,
    limit: Option<i64>,
    page_token: Option<String>,
}

impl ListContextsQueryRequestBuilder {
    pub fn direction(mut self, value: ListContextsA2ARequestDirection) -> Self {
        self.direction = Some(value);
        self
    }

    pub fn limit(mut self, value: i64) -> Self {
        self.limit = Some(value);
        self
    }

    pub fn page_token(mut self, value: impl Into<String>) -> Self {
        self.page_token = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`ListContextsQueryRequest`].
    pub fn build(self) -> Result<ListContextsQueryRequest, BuildError> {
        Ok(ListContextsQueryRequest {
            direction: self.direction,
            limit: self.limit,
            page_token: self.page_token,
        })
    }
}
