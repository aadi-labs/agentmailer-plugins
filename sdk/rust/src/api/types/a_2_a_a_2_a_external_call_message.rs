pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct A2AExternalCallMessage {
    #[serde(rename = "messageId")]
    #[serde(default)]
    pub message_id: String,
    #[serde(rename = "contextId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub context_id: Option<String>,
    #[serde(rename = "taskId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub task_id: Option<String>,
    pub role: A2AExternalCallMessageRole,
    #[serde(default)]
    pub parts: Vec<A2AExternalCallMessagePartsItem>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub metadata: Option<HashMap<String, Option<A2AExternalCallSchema0>>>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub extensions: Option<Vec<String>>,
    #[serde(rename = "referenceTaskIds")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub reference_task_ids: Option<Vec<String>>,
}

impl A2AExternalCallMessage {
    pub fn builder() -> A2AExternalCallMessageBuilder {
        <A2AExternalCallMessageBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AExternalCallMessageBuilder {
    message_id: Option<String>,
    context_id: Option<String>,
    task_id: Option<String>,
    role: Option<A2AExternalCallMessageRole>,
    parts: Option<Vec<A2AExternalCallMessagePartsItem>>,
    metadata: Option<HashMap<String, Option<A2AExternalCallSchema0>>>,
    extensions: Option<Vec<String>>,
    reference_task_ids: Option<Vec<String>>,
}

impl A2AExternalCallMessageBuilder {
    pub fn message_id(mut self, value: impl Into<String>) -> Self {
        self.message_id = Some(value.into());
        self
    }

    pub fn context_id(mut self, value: impl Into<String>) -> Self {
        self.context_id = Some(value.into());
        self
    }

    pub fn task_id(mut self, value: impl Into<String>) -> Self {
        self.task_id = Some(value.into());
        self
    }

    pub fn role(mut self, value: A2AExternalCallMessageRole) -> Self {
        self.role = Some(value);
        self
    }

    pub fn parts(mut self, value: Vec<A2AExternalCallMessagePartsItem>) -> Self {
        self.parts = Some(value);
        self
    }

    pub fn metadata(mut self, value: HashMap<String, Option<A2AExternalCallSchema0>>) -> Self {
        self.metadata = Some(value);
        self
    }

    pub fn extensions(mut self, value: Vec<String>) -> Self {
        self.extensions = Some(value);
        self
    }

    pub fn reference_task_ids(mut self, value: Vec<String>) -> Self {
        self.reference_task_ids = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2AExternalCallMessage`].
    /// This method will fail if any of the following fields are not set:
    /// - [`message_id`](A2AExternalCallMessageBuilder::message_id)
    /// - [`role`](A2AExternalCallMessageBuilder::role)
    /// - [`parts`](A2AExternalCallMessageBuilder::parts)
    pub fn build(self) -> Result<A2AExternalCallMessage, BuildError> {
        Ok(A2AExternalCallMessage {
            message_id: self
                .message_id
                .ok_or_else(|| BuildError::missing_field("message_id"))?,
            context_id: self.context_id,
            task_id: self.task_id,
            role: self.role.ok_or_else(|| BuildError::missing_field("role"))?,
            parts: self
                .parts
                .ok_or_else(|| BuildError::missing_field("parts"))?,
            metadata: self.metadata,
            extensions: self.extensions,
            reference_task_ids: self.reference_task_ids,
        })
    }
}
