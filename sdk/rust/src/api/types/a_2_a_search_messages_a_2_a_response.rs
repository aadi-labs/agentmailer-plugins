pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct SearchMessagesA2AResponse {
    #[serde(default)]
    pub messages: Vec<A2AMessageSearchHit>,
    #[serde(rename = "nextPageToken")]
    #[serde(default)]
    pub next_page_token: String,
}

impl SearchMessagesA2AResponse {
    pub fn builder() -> SearchMessagesA2AResponseBuilder {
        <SearchMessagesA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct SearchMessagesA2AResponseBuilder {
    messages: Option<Vec<A2AMessageSearchHit>>,
    next_page_token: Option<String>,
}

impl SearchMessagesA2AResponseBuilder {
    pub fn messages(mut self, value: Vec<A2AMessageSearchHit>) -> Self {
        self.messages = Some(value);
        self
    }

    pub fn next_page_token(mut self, value: impl Into<String>) -> Self {
        self.next_page_token = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`SearchMessagesA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`messages`](SearchMessagesA2AResponseBuilder::messages)
    /// - [`next_page_token`](SearchMessagesA2AResponseBuilder::next_page_token)
    pub fn build(self) -> Result<SearchMessagesA2AResponse, BuildError> {
        Ok(SearchMessagesA2AResponse {
            messages: self
                .messages
                .ok_or_else(|| BuildError::missing_field("messages"))?,
            next_page_token: self
                .next_page_token
                .ok_or_else(|| BuildError::missing_field("next_page_token"))?,
        })
    }
}
