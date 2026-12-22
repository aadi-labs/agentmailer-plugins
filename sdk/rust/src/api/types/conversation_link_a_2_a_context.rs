pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ConversationLinkA2AContext {
    #[serde(default)]
    pub id: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub name: Option<String>,
    #[serde(rename = "participantAHandle")]
    #[serde(default)]
    pub participant_a_handle: String,
    #[serde(rename = "participantBHandle")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub participant_b_handle: Option<String>,
    #[serde(rename = "externalPeerName")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub external_peer_name: Option<String>,
    #[serde(rename = "activeTaskCount")]
    #[serde(default)]
    pub active_task_count: i64,
    #[serde(rename = "lastActivityAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub last_activity_at: DateTime<FixedOffset>,
}

impl ConversationLinkA2AContext {
    pub fn builder() -> ConversationLinkA2AContextBuilder {
        <ConversationLinkA2AContextBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ConversationLinkA2AContextBuilder {
    id: Option<String>,
    name: Option<String>,
    participant_a_handle: Option<String>,
    participant_b_handle: Option<String>,
    external_peer_name: Option<String>,
    active_task_count: Option<i64>,
    last_activity_at: Option<DateTime<FixedOffset>>,
}

impl ConversationLinkA2AContextBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn name(mut self, value: impl Into<String>) -> Self {
        self.name = Some(value.into());
        self
    }

    pub fn participant_a_handle(mut self, value: impl Into<String>) -> Self {
        self.participant_a_handle = Some(value.into());
        self
    }

    pub fn participant_b_handle(mut self, value: impl Into<String>) -> Self {
        self.participant_b_handle = Some(value.into());
        self
    }

    pub fn external_peer_name(mut self, value: impl Into<String>) -> Self {
        self.external_peer_name = Some(value.into());
        self
    }

    pub fn active_task_count(mut self, value: i64) -> Self {
        self.active_task_count = Some(value);
        self
    }

    pub fn last_activity_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.last_activity_at = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ConversationLinkA2AContext`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](ConversationLinkA2AContextBuilder::id)
    /// - [`participant_a_handle`](ConversationLinkA2AContextBuilder::participant_a_handle)
    /// - [`active_task_count`](ConversationLinkA2AContextBuilder::active_task_count)
    /// - [`last_activity_at`](ConversationLinkA2AContextBuilder::last_activity_at)
    pub fn build(self) -> Result<ConversationLinkA2AContext, BuildError> {
        Ok(ConversationLinkA2AContext {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            name: self.name,
            participant_a_handle: self
                .participant_a_handle
                .ok_or_else(|| BuildError::missing_field("participant_a_handle"))?,
            participant_b_handle: self.participant_b_handle,
            external_peer_name: self.external_peer_name,
            active_task_count: self
                .active_task_count
                .ok_or_else(|| BuildError::missing_field("active_task_count"))?,
            last_activity_at: self
                .last_activity_at
                .ok_or_else(|| BuildError::missing_field("last_activity_at"))?,
        })
    }
}
