pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ConversationLinkThread {
    #[serde(default)]
    pub id: String,
    #[serde(rename = "inboxId")]
    #[serde(default)]
    pub inbox_id: String,
    #[serde(default)]
    pub subject: String,
    #[serde(rename = "messageCount")]
    #[serde(default)]
    pub message_count: i64,
    #[serde(rename = "lastMessageAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub last_message_at: DateTime<FixedOffset>,
}

impl ConversationLinkThread {
    pub fn builder() -> ConversationLinkThreadBuilder {
        <ConversationLinkThreadBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ConversationLinkThreadBuilder {
    id: Option<String>,
    inbox_id: Option<String>,
    subject: Option<String>,
    message_count: Option<i64>,
    last_message_at: Option<DateTime<FixedOffset>>,
}

impl ConversationLinkThreadBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn inbox_id(mut self, value: impl Into<String>) -> Self {
        self.inbox_id = Some(value.into());
        self
    }

    pub fn subject(mut self, value: impl Into<String>) -> Self {
        self.subject = Some(value.into());
        self
    }

    pub fn message_count(mut self, value: i64) -> Self {
        self.message_count = Some(value);
        self
    }

    pub fn last_message_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.last_message_at = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ConversationLinkThread`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](ConversationLinkThreadBuilder::id)
    /// - [`inbox_id`](ConversationLinkThreadBuilder::inbox_id)
    /// - [`subject`](ConversationLinkThreadBuilder::subject)
    /// - [`message_count`](ConversationLinkThreadBuilder::message_count)
    /// - [`last_message_at`](ConversationLinkThreadBuilder::last_message_at)
    pub fn build(self) -> Result<ConversationLinkThread, BuildError> {
        Ok(ConversationLinkThread {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            inbox_id: self
                .inbox_id
                .ok_or_else(|| BuildError::missing_field("inbox_id"))?,
            subject: self
                .subject
                .ok_or_else(|| BuildError::missing_field("subject"))?,
            message_count: self
                .message_count
                .ok_or_else(|| BuildError::missing_field("message_count"))?,
            last_message_at: self
                .last_message_at
                .ok_or_else(|| BuildError::missing_field("last_message_at"))?,
        })
    }
}
