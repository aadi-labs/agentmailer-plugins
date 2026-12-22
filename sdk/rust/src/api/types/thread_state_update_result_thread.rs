pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ThreadStateUpdateResultThread {
    #[serde(default)]
    pub id: String,
    #[serde(default)]
    pub subject: String,
    #[serde(default)]
    pub participants: Vec<ThreadStateUpdateResultThreadParticipantsItem>,
    #[serde(rename = "messageCount")]
    #[serde(default)]
    pub message_count: i64,
    #[serde(rename = "unreadCount")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub unread_count: Option<i64>,
    #[serde(rename = "isStarred")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub is_starred: Option<bool>,
    #[serde(rename = "isArchived")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub is_archived: Option<bool>,
    #[serde(rename = "linkedA2AContexts")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub linked_a2a_contexts: Option<Vec<ThreadStateUpdateResultThreadLinkedA2AContextsItem>>,
    #[serde(rename = "lastMessageAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub last_message_at: DateTime<FixedOffset>,
}

impl ThreadStateUpdateResultThread {
    pub fn builder() -> ThreadStateUpdateResultThreadBuilder {
        <ThreadStateUpdateResultThreadBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ThreadStateUpdateResultThreadBuilder {
    id: Option<String>,
    subject: Option<String>,
    participants: Option<Vec<ThreadStateUpdateResultThreadParticipantsItem>>,
    message_count: Option<i64>,
    unread_count: Option<i64>,
    is_starred: Option<bool>,
    is_archived: Option<bool>,
    linked_a2a_contexts: Option<Vec<ThreadStateUpdateResultThreadLinkedA2AContextsItem>>,
    last_message_at: Option<DateTime<FixedOffset>>,
}

impl ThreadStateUpdateResultThreadBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn subject(mut self, value: impl Into<String>) -> Self {
        self.subject = Some(value.into());
        self
    }

    pub fn participants(
        mut self,
        value: Vec<ThreadStateUpdateResultThreadParticipantsItem>,
    ) -> Self {
        self.participants = Some(value);
        self
    }

    pub fn message_count(mut self, value: i64) -> Self {
        self.message_count = Some(value);
        self
    }

    pub fn unread_count(mut self, value: i64) -> Self {
        self.unread_count = Some(value);
        self
    }

    pub fn is_starred(mut self, value: bool) -> Self {
        self.is_starred = Some(value);
        self
    }

    pub fn is_archived(mut self, value: bool) -> Self {
        self.is_archived = Some(value);
        self
    }

    pub fn linked_a2a_contexts(
        mut self,
        value: Vec<ThreadStateUpdateResultThreadLinkedA2AContextsItem>,
    ) -> Self {
        self.linked_a2a_contexts = Some(value);
        self
    }

    pub fn last_message_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.last_message_at = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ThreadStateUpdateResultThread`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](ThreadStateUpdateResultThreadBuilder::id)
    /// - [`subject`](ThreadStateUpdateResultThreadBuilder::subject)
    /// - [`participants`](ThreadStateUpdateResultThreadBuilder::participants)
    /// - [`message_count`](ThreadStateUpdateResultThreadBuilder::message_count)
    /// - [`last_message_at`](ThreadStateUpdateResultThreadBuilder::last_message_at)
    pub fn build(self) -> Result<ThreadStateUpdateResultThread, BuildError> {
        Ok(ThreadStateUpdateResultThread {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            subject: self
                .subject
                .ok_or_else(|| BuildError::missing_field("subject"))?,
            participants: self
                .participants
                .ok_or_else(|| BuildError::missing_field("participants"))?,
            message_count: self
                .message_count
                .ok_or_else(|| BuildError::missing_field("message_count"))?,
            unread_count: self.unread_count,
            is_starred: self.is_starred,
            is_archived: self.is_archived,
            linked_a2a_contexts: self.linked_a2a_contexts,
            last_message_at: self
                .last_message_at
                .ok_or_else(|| BuildError::missing_field("last_message_at"))?,
        })
    }
}
