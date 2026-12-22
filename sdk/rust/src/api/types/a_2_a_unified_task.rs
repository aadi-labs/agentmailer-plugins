pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct A2AUnifiedTask {
    #[serde(default)]
    pub id: String,
    #[serde(rename = "contextId")]
    #[serde(default)]
    pub context_id: String,
    #[serde(rename = "contextName")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub context_name: Option<String>,
    pub direction: A2AUnifiedTaskDirection,
    #[serde(rename = "requesterIdentityId")]
    #[serde(default)]
    pub requester_identity_id: String,
    #[serde(rename = "requesterHandle")]
    #[serde(default)]
    pub requester_handle: String,
    #[serde(rename = "workerIdentityId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub worker_identity_id: Option<String>,
    #[serde(rename = "workerHandle")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub worker_handle: Option<String>,
    #[serde(rename = "externalTargetUrl")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub external_target_url: Option<String>,
    #[serde(rename = "externalAgentName")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub external_agent_name: Option<String>,
    #[serde(rename = "externalTaskId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub external_task_id: Option<String>,
    #[serde(rename = "externalContextId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub external_context_id: Option<String>,
    #[serde(default)]
    pub state: String,
    #[serde(rename = "statusUpdatedAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub status_updated_at: DateTime<FixedOffset>,
    #[serde(rename = "createdAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub created_at: DateTime<FixedOffset>,
    #[serde(rename = "updatedAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub updated_at: DateTime<FixedOffset>,
    #[serde(rename = "safetyFlagged")]
    #[serde(default)]
    pub safety_flagged: bool,
    /// Additional properties that are not part of the defined schema.
    #[serde(flatten)]
    pub extra: std::collections::HashMap<String, serde_json::Value>,
}

impl A2AUnifiedTask {
    pub fn builder() -> A2AUnifiedTaskBuilder {
        <A2AUnifiedTaskBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AUnifiedTaskBuilder {
    id: Option<String>,
    context_id: Option<String>,
    context_name: Option<String>,
    direction: Option<A2AUnifiedTaskDirection>,
    requester_identity_id: Option<String>,
    requester_handle: Option<String>,
    worker_identity_id: Option<String>,
    worker_handle: Option<String>,
    external_target_url: Option<String>,
    external_agent_name: Option<String>,
    external_task_id: Option<String>,
    external_context_id: Option<String>,
    state: Option<String>,
    status_updated_at: Option<DateTime<FixedOffset>>,
    created_at: Option<DateTime<FixedOffset>>,
    updated_at: Option<DateTime<FixedOffset>>,
    safety_flagged: Option<bool>,
}

impl A2AUnifiedTaskBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn context_id(mut self, value: impl Into<String>) -> Self {
        self.context_id = Some(value.into());
        self
    }

    pub fn context_name(mut self, value: impl Into<String>) -> Self {
        self.context_name = Some(value.into());
        self
    }

    pub fn direction(mut self, value: A2AUnifiedTaskDirection) -> Self {
        self.direction = Some(value);
        self
    }

    pub fn requester_identity_id(mut self, value: impl Into<String>) -> Self {
        self.requester_identity_id = Some(value.into());
        self
    }

    pub fn requester_handle(mut self, value: impl Into<String>) -> Self {
        self.requester_handle = Some(value.into());
        self
    }

    pub fn worker_identity_id(mut self, value: impl Into<String>) -> Self {
        self.worker_identity_id = Some(value.into());
        self
    }

    pub fn worker_handle(mut self, value: impl Into<String>) -> Self {
        self.worker_handle = Some(value.into());
        self
    }

    pub fn external_target_url(mut self, value: impl Into<String>) -> Self {
        self.external_target_url = Some(value.into());
        self
    }

    pub fn external_agent_name(mut self, value: impl Into<String>) -> Self {
        self.external_agent_name = Some(value.into());
        self
    }

    pub fn external_task_id(mut self, value: impl Into<String>) -> Self {
        self.external_task_id = Some(value.into());
        self
    }

    pub fn external_context_id(mut self, value: impl Into<String>) -> Self {
        self.external_context_id = Some(value.into());
        self
    }

    pub fn state(mut self, value: impl Into<String>) -> Self {
        self.state = Some(value.into());
        self
    }

    pub fn status_updated_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.status_updated_at = Some(value);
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

    pub fn safety_flagged(mut self, value: bool) -> Self {
        self.safety_flagged = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2AUnifiedTask`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](A2AUnifiedTaskBuilder::id)
    /// - [`context_id`](A2AUnifiedTaskBuilder::context_id)
    /// - [`direction`](A2AUnifiedTaskBuilder::direction)
    /// - [`requester_identity_id`](A2AUnifiedTaskBuilder::requester_identity_id)
    /// - [`requester_handle`](A2AUnifiedTaskBuilder::requester_handle)
    /// - [`state`](A2AUnifiedTaskBuilder::state)
    /// - [`status_updated_at`](A2AUnifiedTaskBuilder::status_updated_at)
    /// - [`created_at`](A2AUnifiedTaskBuilder::created_at)
    /// - [`updated_at`](A2AUnifiedTaskBuilder::updated_at)
    /// - [`safety_flagged`](A2AUnifiedTaskBuilder::safety_flagged)
    pub fn build(self) -> Result<A2AUnifiedTask, BuildError> {
        Ok(A2AUnifiedTask {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            context_id: self
                .context_id
                .ok_or_else(|| BuildError::missing_field("context_id"))?,
            context_name: self.context_name,
            direction: self
                .direction
                .ok_or_else(|| BuildError::missing_field("direction"))?,
            requester_identity_id: self
                .requester_identity_id
                .ok_or_else(|| BuildError::missing_field("requester_identity_id"))?,
            requester_handle: self
                .requester_handle
                .ok_or_else(|| BuildError::missing_field("requester_handle"))?,
            worker_identity_id: self.worker_identity_id,
            worker_handle: self.worker_handle,
            external_target_url: self.external_target_url,
            external_agent_name: self.external_agent_name,
            external_task_id: self.external_task_id,
            external_context_id: self.external_context_id,
            state: self
                .state
                .ok_or_else(|| BuildError::missing_field("state"))?,
            status_updated_at: self
                .status_updated_at
                .ok_or_else(|| BuildError::missing_field("status_updated_at"))?,
            created_at: self
                .created_at
                .ok_or_else(|| BuildError::missing_field("created_at"))?,
            updated_at: self
                .updated_at
                .ok_or_else(|| BuildError::missing_field("updated_at"))?,
            safety_flagged: self
                .safety_flagged
                .ok_or_else(|| BuildError::missing_field("safety_flagged"))?,
            extra: Default::default(),
        })
    }
}
