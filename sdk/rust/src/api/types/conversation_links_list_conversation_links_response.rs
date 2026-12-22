pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ListConversationLinksResponse {
    #[serde(default)]
    pub links: Vec<ConversationLink>,
}

impl ListConversationLinksResponse {
    pub fn builder() -> ListConversationLinksResponseBuilder {
        <ListConversationLinksResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ListConversationLinksResponseBuilder {
    links: Option<Vec<ConversationLink>>,
}

impl ListConversationLinksResponseBuilder {
    pub fn links(mut self, value: Vec<ConversationLink>) -> Self {
        self.links = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ListConversationLinksResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`links`](ListConversationLinksResponseBuilder::links)
    pub fn build(self) -> Result<ListConversationLinksResponse, BuildError> {
        Ok(ListConversationLinksResponse {
            links: self
                .links
                .ok_or_else(|| BuildError::missing_field("links"))?,
        })
    }
}
