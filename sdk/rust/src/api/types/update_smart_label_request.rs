pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct UpdateSmartLabelRequest {
    #[serde(rename = "inboxId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub inbox_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub name: Option<String>,
    #[serde(rename = "labelName")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub label_name: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub color: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub prompt: Option<String>,
    #[serde(rename = "minConfidence")]
    #[serde(skip_serializing_if = "Option::is_none")]
    #[serde(default)]
    #[serde(with = "crate::core::number_serializers::option")]
    pub min_confidence: Option<f64>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub enabled: Option<bool>,
}

impl UpdateSmartLabelRequest {
    pub fn builder() -> UpdateSmartLabelRequestBuilder {
        <UpdateSmartLabelRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct UpdateSmartLabelRequestBuilder {
    inbox_id: Option<String>,
    name: Option<String>,
    label_name: Option<String>,
    color: Option<String>,
    prompt: Option<String>,
    min_confidence: Option<f64>,
    enabled: Option<bool>,
}

impl UpdateSmartLabelRequestBuilder {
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

    /// Consumes the builder and constructs a [`UpdateSmartLabelRequest`].
    pub fn build(self) -> Result<UpdateSmartLabelRequest, BuildError> {
        Ok(UpdateSmartLabelRequest {
            inbox_id: self.inbox_id,
            name: self.name,
            label_name: self.label_name,
            color: self.color,
            prompt: self.prompt,
            min_confidence: self.min_confidence,
            enabled: self.enabled,
        })
    }
}
