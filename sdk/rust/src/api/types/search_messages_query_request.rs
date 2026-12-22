pub use crate::prelude::*;

/// Query parameters for searchMessages
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct SearchMessagesQueryRequest {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub q: Option<String>,
    #[serde(rename = "contextId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub context_id: Option<String>,
    #[serde(rename = "taskId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub task_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub limit: Option<i64>,
    #[serde(rename = "pageToken")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub page_token: Option<String>,
}

impl SearchMessagesQueryRequest {
    pub fn builder() -> SearchMessagesQueryRequestBuilder {
        <SearchMessagesQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct SearchMessagesQueryRequestBuilder {
    q: Option<String>,
    context_id: Option<String>,
    task_id: Option<String>,
    limit: Option<i64>,
    page_token: Option<String>,
}

impl SearchMessagesQueryRequestBuilder {
    pub fn q(mut self, value: impl Into<String>) -> Self {
        self.q = Some(value.into());
        self
    }

    pub fn context_id(mut self, value: impl Into<String>) -> Self {
        self.context_id = Some(value.into());
        self
    }

    pub fn task_id(mut self, value: impl Into<String>) -> Self {
        self.task_id = Some(value.into());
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

    /// Consumes the builder and constructs a [`SearchMessagesQueryRequest`].
    pub fn build(self) -> Result<SearchMessagesQueryRequest, BuildError> {
        Ok(SearchMessagesQueryRequest {
            q: self.q,
            context_id: self.context_id,
            task_id: self.task_id,
            limit: self.limit,
            page_token: self.page_token,
        })
    }
}
