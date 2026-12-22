pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ConversationLink {
    #[serde(default)]
    pub id: String,
    #[serde(rename = "organizationId")]
    #[serde(default)]
    pub organization_id: String,
    #[serde(rename = "emailThreadId")]
    #[serde(default)]
    pub email_thread_id: String,
    #[serde(rename = "a2aContextId")]
    #[serde(default)]
    pub a2a_context_id: String,
    #[serde(rename = "createdByIdentityId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub created_by_identity_id: Option<String>,
    #[serde(rename = "createdByUserId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub created_by_user_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub note: Option<String>,
    #[serde(rename = "createdAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub created_at: DateTime<FixedOffset>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub thread: Option<ConversationLinkThread>,
    #[serde(rename = "a2aContext")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub a2a_context: Option<ConversationLinkA2AContext>,
}

impl ConversationLink {
    pub fn builder() -> ConversationLinkBuilder {
        <ConversationLinkBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ConversationLinkBuilder {
    id: Option<String>,
    organization_id: Option<String>,
    email_thread_id: Option<String>,
    a2a_context_id: Option<String>,
    created_by_identity_id: Option<String>,
    created_by_user_id: Option<String>,
    note: Option<String>,
    created_at: Option<DateTime<FixedOffset>>,
    thread: Option<ConversationLinkThread>,
    a2a_context: Option<ConversationLinkA2AContext>,
}

impl ConversationLinkBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn organization_id(mut self, value: impl Into<String>) -> Self {
        self.organization_id = Some(value.into());
        self
    }

    pub fn email_thread_id(mut self, value: impl Into<String>) -> Self {
        self.email_thread_id = Some(value.into());
        self
    }

    pub fn a2a_context_id(mut self, value: impl Into<String>) -> Self {
        self.a2a_context_id = Some(value.into());
        self
    }

    pub fn created_by_identity_id(mut self, value: impl Into<String>) -> Self {
        self.created_by_identity_id = Some(value.into());
        self
    }

    pub fn created_by_user_id(mut self, value: impl Into<String>) -> Self {
        self.created_by_user_id = Some(value.into());
        self
    }

    pub fn note(mut self, value: impl Into<String>) -> Self {
        self.note = Some(value.into());
        self
    }

    pub fn created_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.created_at = Some(value);
        self
    }

    pub fn thread(mut self, value: ConversationLinkThread) -> Self {
        self.thread = Some(value);
        self
    }

    pub fn a2a_context(mut self, value: ConversationLinkA2AContext) -> Self {
        self.a2a_context = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ConversationLink`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](ConversationLinkBuilder::id)
    /// - [`organization_id`](ConversationLinkBuilder::organization_id)
    /// - [`email_thread_id`](ConversationLinkBuilder::email_thread_id)
    /// - [`a2a_context_id`](ConversationLinkBuilder::a2a_context_id)
    /// - [`created_at`](ConversationLinkBuilder::created_at)
    pub fn build(self) -> Result<ConversationLink, BuildError> {
        Ok(ConversationLink {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            organization_id: self
                .organization_id
                .ok_or_else(|| BuildError::missing_field("organization_id"))?,
            email_thread_id: self
                .email_thread_id
                .ok_or_else(|| BuildError::missing_field("email_thread_id"))?,
            a2a_context_id: self
                .a2a_context_id
                .ok_or_else(|| BuildError::missing_field("a2a_context_id"))?,
            created_by_identity_id: self.created_by_identity_id,
            created_by_user_id: self.created_by_user_id,
            note: self.note,
            created_at: self
                .created_at
                .ok_or_else(|| BuildError::missing_field("created_at"))?,
            thread: self.thread,
            a2a_context: self.a2a_context,
        })
    }
}
