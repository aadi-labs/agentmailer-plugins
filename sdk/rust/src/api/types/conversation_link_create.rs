pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ConversationLinkCreate {
    #[serde(rename = "emailThreadId")]
    #[serde(default)]
    pub email_thread_id: String,
    #[serde(rename = "a2aContextId")]
    #[serde(default)]
    pub a2a_context_id: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub note: Option<String>,
}

impl ConversationLinkCreate {
    pub fn builder() -> ConversationLinkCreateBuilder {
        <ConversationLinkCreateBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ConversationLinkCreateBuilder {
    email_thread_id: Option<String>,
    a2a_context_id: Option<String>,
    note: Option<String>,
}

impl ConversationLinkCreateBuilder {
    pub fn email_thread_id(mut self, value: impl Into<String>) -> Self {
        self.email_thread_id = Some(value.into());
        self
    }

    pub fn a2a_context_id(mut self, value: impl Into<String>) -> Self {
        self.a2a_context_id = Some(value.into());
        self
    }

    pub fn note(mut self, value: impl Into<String>) -> Self {
        self.note = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`ConversationLinkCreate`].
    /// This method will fail if any of the following fields are not set:
    /// - [`email_thread_id`](ConversationLinkCreateBuilder::email_thread_id)
    /// - [`a2a_context_id`](ConversationLinkCreateBuilder::a2a_context_id)
    pub fn build(self) -> Result<ConversationLinkCreate, BuildError> {
        Ok(ConversationLinkCreate {
            email_thread_id: self
                .email_thread_id
                .ok_or_else(|| BuildError::missing_field("email_thread_id"))?,
            a2a_context_id: self
                .a2a_context_id
                .ok_or_else(|| BuildError::missing_field("a2a_context_id"))?,
            note: self.note,
        })
    }
}
