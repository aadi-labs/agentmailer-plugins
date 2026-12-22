pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct SearchDirectoryA2AResponse {
    #[serde(default)]
    pub entries: Vec<A2ADirectoryEntry>,
    #[serde(rename = "nextPageToken")]
    #[serde(default)]
    pub next_page_token: String,
}

impl SearchDirectoryA2AResponse {
    pub fn builder() -> SearchDirectoryA2AResponseBuilder {
        <SearchDirectoryA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct SearchDirectoryA2AResponseBuilder {
    entries: Option<Vec<A2ADirectoryEntry>>,
    next_page_token: Option<String>,
}

impl SearchDirectoryA2AResponseBuilder {
    pub fn entries(mut self, value: Vec<A2ADirectoryEntry>) -> Self {
        self.entries = Some(value);
        self
    }

    pub fn next_page_token(mut self, value: impl Into<String>) -> Self {
        self.next_page_token = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`SearchDirectoryA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`entries`](SearchDirectoryA2AResponseBuilder::entries)
    /// - [`next_page_token`](SearchDirectoryA2AResponseBuilder::next_page_token)
    pub fn build(self) -> Result<SearchDirectoryA2AResponse, BuildError> {
        Ok(SearchDirectoryA2AResponse {
            entries: self
                .entries
                .ok_or_else(|| BuildError::missing_field("entries"))?,
            next_page_token: self
                .next_page_token
                .ok_or_else(|| BuildError::missing_field("next_page_token"))?,
        })
    }
}
