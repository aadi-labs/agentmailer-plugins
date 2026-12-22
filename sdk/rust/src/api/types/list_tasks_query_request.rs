pub use crate::prelude::*;

/// Query parameters for listTasks
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ListTasksQueryRequest {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub direction: Option<ListTasksA2ARequestDirection>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub state: Option<ListTasksA2ARequestState>,
    #[serde(rename = "contextId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub context_id: Option<String>,
    #[serde(rename = "peerHandle")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub peer_handle: Option<String>,
    #[serde(rename = "historyLength")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub history_length: Option<i64>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub limit: Option<i64>,
    #[serde(rename = "pageToken")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub page_token: Option<String>,
}

impl ListTasksQueryRequest {
    pub fn builder() -> ListTasksQueryRequestBuilder {
        <ListTasksQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ListTasksQueryRequestBuilder {
    direction: Option<ListTasksA2ARequestDirection>,
    state: Option<ListTasksA2ARequestState>,
    context_id: Option<String>,
    peer_handle: Option<String>,
    history_length: Option<i64>,
    limit: Option<i64>,
    page_token: Option<String>,
}

impl ListTasksQueryRequestBuilder {
    pub fn direction(mut self, value: ListTasksA2ARequestDirection) -> Self {
        self.direction = Some(value);
        self
    }

    pub fn state(mut self, value: ListTasksA2ARequestState) -> Self {
        self.state = Some(value);
        self
    }

    pub fn context_id(mut self, value: impl Into<String>) -> Self {
        self.context_id = Some(value.into());
        self
    }

    pub fn peer_handle(mut self, value: impl Into<String>) -> Self {
        self.peer_handle = Some(value.into());
        self
    }

    pub fn history_length(mut self, value: i64) -> Self {
        self.history_length = Some(value);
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

    /// Consumes the builder and constructs a [`ListTasksQueryRequest`].
    pub fn build(self) -> Result<ListTasksQueryRequest, BuildError> {
        Ok(ListTasksQueryRequest {
            direction: self.direction,
            state: self.state,
            context_id: self.context_id,
            peer_handle: self.peer_handle,
            history_length: self.history_length,
            limit: self.limit,
            page_token: self.page_token,
        })
    }
}
