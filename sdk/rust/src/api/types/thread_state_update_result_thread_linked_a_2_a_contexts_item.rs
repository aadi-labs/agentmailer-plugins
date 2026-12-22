pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ThreadStateUpdateResultThreadLinkedA2AContextsItem {
    #[serde(rename = "linkId")]
    #[serde(default)]
    pub link_id: String,
    #[serde(rename = "contextId")]
    #[serde(default)]
    pub context_id: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub name: Option<String>,
    #[serde(rename = "peerHandle")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub peer_handle: Option<String>,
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
    #[serde(skip_serializing_if = "Option::is_none")]
    pub note: Option<String>,
    #[serde(rename = "createdAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub created_at: DateTime<FixedOffset>,
}

impl ThreadStateUpdateResultThreadLinkedA2AContextsItem {
    pub fn builder() -> ThreadStateUpdateResultThreadLinkedA2AContextsItemBuilder {
        <ThreadStateUpdateResultThreadLinkedA2AContextsItemBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ThreadStateUpdateResultThreadLinkedA2AContextsItemBuilder {
    link_id: Option<String>,
    context_id: Option<String>,
    name: Option<String>,
    peer_handle: Option<String>,
    external_peer_name: Option<String>,
    active_task_count: Option<i64>,
    last_activity_at: Option<DateTime<FixedOffset>>,
    note: Option<String>,
    created_at: Option<DateTime<FixedOffset>>,
}

impl ThreadStateUpdateResultThreadLinkedA2AContextsItemBuilder {
    pub fn link_id(mut self, value: impl Into<String>) -> Self {
        self.link_id = Some(value.into());
        self
    }

    pub fn context_id(mut self, value: impl Into<String>) -> Self {
        self.context_id = Some(value.into());
        self
    }

    pub fn name(mut self, value: impl Into<String>) -> Self {
        self.name = Some(value.into());
        self
    }

    pub fn peer_handle(mut self, value: impl Into<String>) -> Self {
        self.peer_handle = Some(value.into());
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

    pub fn note(mut self, value: impl Into<String>) -> Self {
        self.note = Some(value.into());
        self
    }

    pub fn created_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.created_at = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ThreadStateUpdateResultThreadLinkedA2AContextsItem`].
    /// This method will fail if any of the following fields are not set:
    /// - [`link_id`](ThreadStateUpdateResultThreadLinkedA2AContextsItemBuilder::link_id)
    /// - [`context_id`](ThreadStateUpdateResultThreadLinkedA2AContextsItemBuilder::context_id)
    /// - [`active_task_count`](ThreadStateUpdateResultThreadLinkedA2AContextsItemBuilder::active_task_count)
    /// - [`last_activity_at`](ThreadStateUpdateResultThreadLinkedA2AContextsItemBuilder::last_activity_at)
    /// - [`created_at`](ThreadStateUpdateResultThreadLinkedA2AContextsItemBuilder::created_at)
    pub fn build(self) -> Result<ThreadStateUpdateResultThreadLinkedA2AContextsItem, BuildError> {
        Ok(ThreadStateUpdateResultThreadLinkedA2AContextsItem {
            link_id: self
                .link_id
                .ok_or_else(|| BuildError::missing_field("link_id"))?,
            context_id: self
                .context_id
                .ok_or_else(|| BuildError::missing_field("context_id"))?,
            name: self.name,
            peer_handle: self.peer_handle,
            external_peer_name: self.external_peer_name,
            active_task_count: self
                .active_task_count
                .ok_or_else(|| BuildError::missing_field("active_task_count"))?,
            last_activity_at: self
                .last_activity_at
                .ok_or_else(|| BuildError::missing_field("last_activity_at"))?,
            note: self.note,
            created_at: self
                .created_at
                .ok_or_else(|| BuildError::missing_field("created_at"))?,
        })
    }
}
