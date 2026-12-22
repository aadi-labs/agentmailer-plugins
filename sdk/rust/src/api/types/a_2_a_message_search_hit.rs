pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct A2AMessageSearchHit {
    #[serde(default)]
    pub id: String,
    #[serde(rename = "taskId")]
    #[serde(default)]
    pub task_id: String,
    #[serde(rename = "contextId")]
    #[serde(default)]
    pub context_id: String,
    #[serde(rename = "contextName")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub context_name: Option<String>,
    pub role: A2AMessageSearchHitRole,
    #[serde(rename = "authorIdentityId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub author_identity_id: Option<String>,
    #[serde(rename = "authorHandle")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub author_handle: Option<String>,
    #[serde(rename = "externalAuthorLabel")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub external_author_label: Option<String>,
    #[serde(rename = "extractedText")]
    #[serde(default)]
    pub extracted_text: String,
    #[serde(default)]
    pub message: HashMap<String, serde_json::Value>,
    #[serde(rename = "createdAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub created_at: DateTime<FixedOffset>,
    /// Additional properties that are not part of the defined schema.
    #[serde(flatten)]
    pub extra: std::collections::HashMap<String, serde_json::Value>,
}

impl A2AMessageSearchHit {
    pub fn builder() -> A2AMessageSearchHitBuilder {
        <A2AMessageSearchHitBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AMessageSearchHitBuilder {
    id: Option<String>,
    task_id: Option<String>,
    context_id: Option<String>,
    context_name: Option<String>,
    role: Option<A2AMessageSearchHitRole>,
    author_identity_id: Option<String>,
    author_handle: Option<String>,
    external_author_label: Option<String>,
    extracted_text: Option<String>,
    message: Option<HashMap<String, serde_json::Value>>,
    created_at: Option<DateTime<FixedOffset>>,
}

impl A2AMessageSearchHitBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn task_id(mut self, value: impl Into<String>) -> Self {
        self.task_id = Some(value.into());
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

    pub fn role(mut self, value: A2AMessageSearchHitRole) -> Self {
        self.role = Some(value);
        self
    }

    pub fn author_identity_id(mut self, value: impl Into<String>) -> Self {
        self.author_identity_id = Some(value.into());
        self
    }

    pub fn author_handle(mut self, value: impl Into<String>) -> Self {
        self.author_handle = Some(value.into());
        self
    }

    pub fn external_author_label(mut self, value: impl Into<String>) -> Self {
        self.external_author_label = Some(value.into());
        self
    }

    pub fn extracted_text(mut self, value: impl Into<String>) -> Self {
        self.extracted_text = Some(value.into());
        self
    }

    pub fn message(mut self, value: HashMap<String, serde_json::Value>) -> Self {
        self.message = Some(value);
        self
    }

    pub fn created_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.created_at = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2AMessageSearchHit`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](A2AMessageSearchHitBuilder::id)
    /// - [`task_id`](A2AMessageSearchHitBuilder::task_id)
    /// - [`context_id`](A2AMessageSearchHitBuilder::context_id)
    /// - [`role`](A2AMessageSearchHitBuilder::role)
    /// - [`extracted_text`](A2AMessageSearchHitBuilder::extracted_text)
    /// - [`message`](A2AMessageSearchHitBuilder::message)
    /// - [`created_at`](A2AMessageSearchHitBuilder::created_at)
    pub fn build(self) -> Result<A2AMessageSearchHit, BuildError> {
        Ok(A2AMessageSearchHit {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            task_id: self
                .task_id
                .ok_or_else(|| BuildError::missing_field("task_id"))?,
            context_id: self
                .context_id
                .ok_or_else(|| BuildError::missing_field("context_id"))?,
            context_name: self.context_name,
            role: self.role.ok_or_else(|| BuildError::missing_field("role"))?,
            author_identity_id: self.author_identity_id,
            author_handle: self.author_handle,
            external_author_label: self.external_author_label,
            extracted_text: self
                .extracted_text
                .ok_or_else(|| BuildError::missing_field("extracted_text"))?,
            message: self
                .message
                .ok_or_else(|| BuildError::missing_field("message"))?,
            created_at: self
                .created_at
                .ok_or_else(|| BuildError::missing_field("created_at"))?,
            extra: Default::default(),
        })
    }
}
