pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct PreviewSmartLabelRequest {
    #[serde(default)]
    pub prompt: String,
    #[serde(rename = "minConfidence")]
    #[serde(skip_serializing_if = "Option::is_none")]
    #[serde(default)]
    #[serde(with = "crate::core::number_serializers::option")]
    pub min_confidence: Option<f64>,
    #[serde(rename = "podId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub pod_id: Option<String>,
    #[serde(rename = "inboxId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub inbox_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub limit: Option<i64>,
}

impl PreviewSmartLabelRequest {
    pub fn builder() -> PreviewSmartLabelRequestBuilder {
        <PreviewSmartLabelRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct PreviewSmartLabelRequestBuilder {
    prompt: Option<String>,
    min_confidence: Option<f64>,
    pod_id: Option<String>,
    inbox_id: Option<String>,
    limit: Option<i64>,
}

impl PreviewSmartLabelRequestBuilder {
    pub fn prompt(mut self, value: impl Into<String>) -> Self {
        self.prompt = Some(value.into());
        self
    }

    pub fn min_confidence(mut self, value: f64) -> Self {
        self.min_confidence = Some(value);
        self
    }

    pub fn pod_id(mut self, value: impl Into<String>) -> Self {
        self.pod_id = Some(value.into());
        self
    }

    pub fn inbox_id(mut self, value: impl Into<String>) -> Self {
        self.inbox_id = Some(value.into());
        self
    }

    pub fn limit(mut self, value: i64) -> Self {
        self.limit = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`PreviewSmartLabelRequest`].
    /// This method will fail if any of the following fields are not set:
    /// - [`prompt`](PreviewSmartLabelRequestBuilder::prompt)
    pub fn build(self) -> Result<PreviewSmartLabelRequest, BuildError> {
        Ok(PreviewSmartLabelRequest {
            prompt: self
                .prompt
                .ok_or_else(|| BuildError::missing_field("prompt"))?,
            min_confidence: self.min_confidence,
            pod_id: self.pod_id,
            inbox_id: self.inbox_id,
            limit: self.limit,
        })
    }
}
