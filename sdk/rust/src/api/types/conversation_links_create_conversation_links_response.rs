pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct CreateConversationLinksResponse {
    #[serde(default)]
    pub link: ConversationLink,
}

impl CreateConversationLinksResponse {
    pub fn builder() -> CreateConversationLinksResponseBuilder {
        <CreateConversationLinksResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct CreateConversationLinksResponseBuilder {
    link: Option<ConversationLink>,
}

impl CreateConversationLinksResponseBuilder {
    pub fn link(mut self, value: ConversationLink) -> Self {
        self.link = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`CreateConversationLinksResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`link`](CreateConversationLinksResponseBuilder::link)
    pub fn build(self) -> Result<CreateConversationLinksResponse, BuildError> {
        Ok(CreateConversationLinksResponse {
            link: self.link.ok_or_else(|| BuildError::missing_field("link"))?,
        })
    }
}
