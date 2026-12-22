pub use crate::prelude::*;

/// Query parameters for list
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ConversationLinksListQueryRequest {
    #[serde(rename = "threadId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub thread_id: Option<String>,
    #[serde(rename = "contextId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub context_id: Option<String>,
}

impl ConversationLinksListQueryRequest {
    pub fn builder() -> ConversationLinksListQueryRequestBuilder {
        <ConversationLinksListQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ConversationLinksListQueryRequestBuilder {
    thread_id: Option<String>,
    context_id: Option<String>,
}

impl ConversationLinksListQueryRequestBuilder {
    pub fn thread_id(mut self, value: impl Into<String>) -> Self {
        self.thread_id = Some(value.into());
        self
    }

    pub fn context_id(mut self, value: impl Into<String>) -> Self {
        self.context_id = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`ConversationLinksListQueryRequest`].
    pub fn build(self) -> Result<ConversationLinksListQueryRequest, BuildError> {
        Ok(ConversationLinksListQueryRequest {
            thread_id: self.thread_id,
            context_id: self.context_id,
        })
    }
}
