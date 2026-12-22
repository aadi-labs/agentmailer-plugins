pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct A2AContextSummary {
    #[serde(default)]
    pub id: String,
    #[serde(default)]
    pub name: String,
    #[serde(rename = "nameIsDefault")]
    #[serde(default)]
    pub name_is_default: bool,
    #[serde(rename = "participantAIdentityId")]
    #[serde(default)]
    pub participant_a_identity_id: String,
    #[serde(rename = "participantBIdentityId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub participant_b_identity_id: Option<String>,
    #[serde(rename = "participantAHandle")]
    #[serde(default)]
    pub participant_a_handle: String,
    #[serde(rename = "participantBHandle")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub participant_b_handle: Option<String>,
    #[serde(rename = "externalPeerUrl")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub external_peer_url: Option<String>,
    #[serde(rename = "externalPeerName")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub external_peer_name: Option<String>,
    #[serde(rename = "externalContextId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub external_context_id: Option<String>,
    #[serde(rename = "createdByIdentityId")]
    #[serde(default)]
    pub created_by_identity_id: String,
    #[serde(rename = "activeTaskCount")]
    #[serde(default)]
    pub active_task_count: i64,
    #[serde(rename = "taskCount")]
    #[serde(default)]
    pub task_count: i64,
    #[serde(rename = "lastActivityAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub last_activity_at: DateTime<FixedOffset>,
    #[serde(rename = "createdAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub created_at: DateTime<FixedOffset>,
    #[serde(rename = "updatedAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub updated_at: DateTime<FixedOffset>,
    /// Additional properties that are not part of the defined schema.
    #[serde(flatten)]
    pub extra: std::collections::HashMap<String, serde_json::Value>,
}

impl A2AContextSummary {
    pub fn builder() -> A2AContextSummaryBuilder {
        <A2AContextSummaryBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AContextSummaryBuilder {
    id: Option<String>,
    name: Option<String>,
    name_is_default: Option<bool>,
    participant_a_identity_id: Option<String>,
    participant_b_identity_id: Option<String>,
    participant_a_handle: Option<String>,
    participant_b_handle: Option<String>,
    external_peer_url: Option<String>,
    external_peer_name: Option<String>,
    external_context_id: Option<String>,
    created_by_identity_id: Option<String>,
    active_task_count: Option<i64>,
    task_count: Option<i64>,
    last_activity_at: Option<DateTime<FixedOffset>>,
    created_at: Option<DateTime<FixedOffset>>,
    updated_at: Option<DateTime<FixedOffset>>,
}

impl A2AContextSummaryBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn name(mut self, value: impl Into<String>) -> Self {
        self.name = Some(value.into());
        self
    }

    pub fn name_is_default(mut self, value: bool) -> Self {
        self.name_is_default = Some(value);
        self
    }

    pub fn participant_a_identity_id(mut self, value: impl Into<String>) -> Self {
        self.participant_a_identity_id = Some(value.into());
        self
    }

    pub fn participant_b_identity_id(mut self, value: impl Into<String>) -> Self {
        self.participant_b_identity_id = Some(value.into());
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

    pub fn external_peer_url(mut self, value: impl Into<String>) -> Self {
        self.external_peer_url = Some(value.into());
        self
    }

    pub fn external_peer_name(mut self, value: impl Into<String>) -> Self {
        self.external_peer_name = Some(value.into());
        self
    }

    pub fn external_context_id(mut self, value: impl Into<String>) -> Self {
        self.external_context_id = Some(value.into());
        self
    }

    pub fn created_by_identity_id(mut self, value: impl Into<String>) -> Self {
        self.created_by_identity_id = Some(value.into());
        self
    }

    pub fn active_task_count(mut self, value: i64) -> Self {
        self.active_task_count = Some(value);
        self
    }

    pub fn task_count(mut self, value: i64) -> Self {
        self.task_count = Some(value);
        self
    }

    pub fn last_activity_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.last_activity_at = Some(value);
        self
    }

    pub fn created_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.created_at = Some(value);
        self
    }

    pub fn updated_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.updated_at = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2AContextSummary`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](A2AContextSummaryBuilder::id)
    /// - [`name`](A2AContextSummaryBuilder::name)
    /// - [`name_is_default`](A2AContextSummaryBuilder::name_is_default)
    /// - [`participant_a_identity_id`](A2AContextSummaryBuilder::participant_a_identity_id)
    /// - [`participant_a_handle`](A2AContextSummaryBuilder::participant_a_handle)
    /// - [`created_by_identity_id`](A2AContextSummaryBuilder::created_by_identity_id)
    /// - [`active_task_count`](A2AContextSummaryBuilder::active_task_count)
    /// - [`task_count`](A2AContextSummaryBuilder::task_count)
    /// - [`last_activity_at`](A2AContextSummaryBuilder::last_activity_at)
    /// - [`created_at`](A2AContextSummaryBuilder::created_at)
    /// - [`updated_at`](A2AContextSummaryBuilder::updated_at)
    pub fn build(self) -> Result<A2AContextSummary, BuildError> {
        Ok(A2AContextSummary {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            name: self.name.ok_or_else(|| BuildError::missing_field("name"))?,
            name_is_default: self
                .name_is_default
                .ok_or_else(|| BuildError::missing_field("name_is_default"))?,
            participant_a_identity_id: self
                .participant_a_identity_id
                .ok_or_else(|| BuildError::missing_field("participant_a_identity_id"))?,
            participant_b_identity_id: self.participant_b_identity_id,
            participant_a_handle: self
                .participant_a_handle
                .ok_or_else(|| BuildError::missing_field("participant_a_handle"))?,
            participant_b_handle: self.participant_b_handle,
            external_peer_url: self.external_peer_url,
            external_peer_name: self.external_peer_name,
            external_context_id: self.external_context_id,
            created_by_identity_id: self
                .created_by_identity_id
                .ok_or_else(|| BuildError::missing_field("created_by_identity_id"))?,
            active_task_count: self
                .active_task_count
                .ok_or_else(|| BuildError::missing_field("active_task_count"))?,
            task_count: self
                .task_count
                .ok_or_else(|| BuildError::missing_field("task_count"))?,
            last_activity_at: self
                .last_activity_at
                .ok_or_else(|| BuildError::missing_field("last_activity_at"))?,
            created_at: self
                .created_at
                .ok_or_else(|| BuildError::missing_field("created_at"))?,
            updated_at: self
                .updated_at
                .ok_or_else(|| BuildError::missing_field("updated_at"))?,
            extra: Default::default(),
        })
    }
}
