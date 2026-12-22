pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct ListContextsA2AResponse {
    #[serde(default)]
    pub contexts: Vec<A2AContextSummary>,
    #[serde(rename = "nextPageToken")]
    #[serde(default)]
    pub next_page_token: String,
}

impl ListContextsA2AResponse {
    pub fn builder() -> ListContextsA2AResponseBuilder {
        <ListContextsA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ListContextsA2AResponseBuilder {
    contexts: Option<Vec<A2AContextSummary>>,
    next_page_token: Option<String>,
}

impl ListContextsA2AResponseBuilder {
    pub fn contexts(mut self, value: Vec<A2AContextSummary>) -> Self {
        self.contexts = Some(value);
        self
    }

    pub fn next_page_token(mut self, value: impl Into<String>) -> Self {
        self.next_page_token = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`ListContextsA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`contexts`](ListContextsA2AResponseBuilder::contexts)
    /// - [`next_page_token`](ListContextsA2AResponseBuilder::next_page_token)
    pub fn build(self) -> Result<ListContextsA2AResponse, BuildError> {
        Ok(ListContextsA2AResponse {
            contexts: self
                .contexts
                .ok_or_else(|| BuildError::missing_field("contexts"))?,
            next_page_token: self
                .next_page_token
                .ok_or_else(|| BuildError::missing_field("next_page_token"))?,
        })
    }
}
