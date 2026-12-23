pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct CreateSmartLabelRequest {
    #[serde(rename = "podId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub pod_id: Option<String>,
    #[serde(rename = "inboxId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub inbox_id: Option<String>,
    #[serde(default)]
    pub name: String,
    #[serde(rename = "labelName")]
    #[serde(default)]
    pub label_name: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub color: Option<String>,
    #[serde(default)]
    pub prompt: String,
    #[serde(rename = "minConfidence")]
    #[serde(skip_serializing_if = "Option::is_none")]
    #[serde(default)]
    #[serde(with = "crate::core::number_serializers::option")]
    pub min_confidence: Option<f64>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub enabled: Option<bool>,
}

impl CreateSmartLabelRequest {
    pub fn builder() -> CreateSmartLabelRequestBuilder {
        <CreateSmartLabelRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct CreateSmartLabelRequestBuilder {
    pod_id: Option<String>,
    inbox_id: Option<String>,
    name: Option<String>,
    label_name: Option<String>,
    color: Option<String>,
    prompt: Option<String>,
    min_confidence: Option<f64>,
    enabled: Option<bool>,
}

impl CreateSmartLabelRequestBuilder {
    pub fn pod_id(mut self, value: impl Into<String>) -> Self {
        self.pod_id = Some(value.into());
        self
    }

    pub fn inbox_id(mut self, value: impl Into<String>) -> Self {
        self.inbox_id = Some(value.into());
        self
    }

    pub fn name(mut self, value: impl Into<String>) -> Self {
        self.name = Some(value.into());
        self
    }

    pub fn label_name(mut self, value: impl Into<String>) -> Self {
        self.label_name = Some(value.into());
        self
    }

    pub fn color(mut self, value: impl Into<String>) -> Self {
        self.color = Some(value.into());
        self
    }

    pub fn prompt(mut self, value: impl Into<String>) -> Self {
        self.prompt = Some(value.into());
        self
    }

    pub fn min_confidence(mut self, value: f64) -> Self {
        self.min_confidence = Some(value);
        self
    }

    pub fn enabled(mut self, value: bool) -> Self {
        self.enabled = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`CreateSmartLabelRequest`].
    /// This method will fail if any of the following fields are not set:
    /// - [`name`](CreateSmartLabelRequestBuilder::name)
    /// - [`label_name`](CreateSmartLabelRequestBuilder::label_name)
    /// - [`prompt`](CreateSmartLabelRequestBuilder::prompt)
    pub fn build(self) -> Result<CreateSmartLabelRequest, BuildError> {
        Ok(CreateSmartLabelRequest {
            pod_id: self.pod_id,
            inbox_id: self.inbox_id,
            name: self.name.ok_or_else(|| BuildError::missing_field("name"))?,
            label_name: self
                .label_name
                .ok_or_else(|| BuildError::missing_field("label_name"))?,
            color: self.color,
            prompt: self
                .prompt
                .ok_or_else(|| BuildError::missing_field("prompt"))?,
            min_confidence: self.min_confidence,
            enabled: self.enabled,
        })
    }
}
