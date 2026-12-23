pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct PreviewSmartLabelResponse {
    #[serde(default)]
    pub model: String,
    #[serde(rename = "minConfidence")]
    #[serde(default)]
    #[serde(with = "crate::core::number_serializers")]
    pub min_confidence: f64,
    #[serde(rename = "evaluatedCount")]
    #[serde(default)]
    pub evaluated_count: i64,
    #[serde(rename = "matchedCount")]
    #[serde(default)]
    pub matched_count: i64,
    #[serde(default)]
    pub samples: Vec<SmartLabelPreviewSample>,
}

impl PreviewSmartLabelResponse {
    pub fn builder() -> PreviewSmartLabelResponseBuilder {
        <PreviewSmartLabelResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct PreviewSmartLabelResponseBuilder {
    model: Option<String>,
    min_confidence: Option<f64>,
    evaluated_count: Option<i64>,
    matched_count: Option<i64>,
    samples: Option<Vec<SmartLabelPreviewSample>>,
}

impl PreviewSmartLabelResponseBuilder {
    pub fn model(mut self, value: impl Into<String>) -> Self {
        self.model = Some(value.into());
        self
    }

    pub fn min_confidence(mut self, value: f64) -> Self {
        self.min_confidence = Some(value);
        self
    }

    pub fn evaluated_count(mut self, value: i64) -> Self {
        self.evaluated_count = Some(value);
        self
    }

    pub fn matched_count(mut self, value: i64) -> Self {
        self.matched_count = Some(value);
        self
    }

    pub fn samples(mut self, value: Vec<SmartLabelPreviewSample>) -> Self {
        self.samples = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`PreviewSmartLabelResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`model`](PreviewSmartLabelResponseBuilder::model)
    /// - [`min_confidence`](PreviewSmartLabelResponseBuilder::min_confidence)
    /// - [`evaluated_count`](PreviewSmartLabelResponseBuilder::evaluated_count)
    /// - [`matched_count`](PreviewSmartLabelResponseBuilder::matched_count)
    /// - [`samples`](PreviewSmartLabelResponseBuilder::samples)
    pub fn build(self) -> Result<PreviewSmartLabelResponse, BuildError> {
        Ok(PreviewSmartLabelResponse {
            model: self
                .model
                .ok_or_else(|| BuildError::missing_field("model"))?,
            min_confidence: self
                .min_confidence
                .ok_or_else(|| BuildError::missing_field("min_confidence"))?,
            evaluated_count: self
                .evaluated_count
                .ok_or_else(|| BuildError::missing_field("evaluated_count"))?,
            matched_count: self
                .matched_count
                .ok_or_else(|| BuildError::missing_field("matched_count"))?,
            samples: self
                .samples
                .ok_or_else(|| BuildError::missing_field("samples"))?,
        })
    }
}
