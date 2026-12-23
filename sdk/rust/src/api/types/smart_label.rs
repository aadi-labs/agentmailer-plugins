pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct SmartLabel {
    #[serde(default)]
    pub id: String,
    #[serde(rename = "podId")]
    #[serde(default)]
    pub pod_id: String,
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
    #[serde(default)]
    #[serde(with = "crate::core::number_serializers")]
    pub min_confidence: f64,
    #[serde(default)]
    pub enabled: bool,
    #[serde(rename = "createdAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub created_at: DateTime<FixedOffset>,
    #[serde(rename = "updatedAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub updated_at: DateTime<FixedOffset>,
}

impl SmartLabel {
    pub fn builder() -> SmartLabelBuilder {
        <SmartLabelBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct SmartLabelBuilder {
    id: Option<String>,
    pod_id: Option<String>,
    inbox_id: Option<String>,
    name: Option<String>,
    label_name: Option<String>,
    color: Option<String>,
    prompt: Option<String>,
    min_confidence: Option<f64>,
    enabled: Option<bool>,
    created_at: Option<DateTime<FixedOffset>>,
    updated_at: Option<DateTime<FixedOffset>>,
}

impl SmartLabelBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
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

    pub fn created_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.created_at = Some(value);
        self
    }

    pub fn updated_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.updated_at = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`SmartLabel`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](SmartLabelBuilder::id)
    /// - [`pod_id`](SmartLabelBuilder::pod_id)
    /// - [`name`](SmartLabelBuilder::name)
    /// - [`label_name`](SmartLabelBuilder::label_name)
    /// - [`prompt`](SmartLabelBuilder::prompt)
    /// - [`min_confidence`](SmartLabelBuilder::min_confidence)
    /// - [`enabled`](SmartLabelBuilder::enabled)
    /// - [`created_at`](SmartLabelBuilder::created_at)
    /// - [`updated_at`](SmartLabelBuilder::updated_at)
    pub fn build(self) -> Result<SmartLabel, BuildError> {
        Ok(SmartLabel {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            pod_id: self
                .pod_id
                .ok_or_else(|| BuildError::missing_field("pod_id"))?,
            inbox_id: self.inbox_id,
            name: self.name.ok_or_else(|| BuildError::missing_field("name"))?,
            label_name: self
                .label_name
                .ok_or_else(|| BuildError::missing_field("label_name"))?,
            color: self.color,
            prompt: self
                .prompt
                .ok_or_else(|| BuildError::missing_field("prompt"))?,
            min_confidence: self
                .min_confidence
                .ok_or_else(|| BuildError::missing_field("min_confidence"))?,
            enabled: self
                .enabled
                .ok_or_else(|| BuildError::missing_field("enabled"))?,
            created_at: self
                .created_at
                .ok_or_else(|| BuildError::missing_field("created_at"))?,
            updated_at: self
                .updated_at
                .ok_or_else(|| BuildError::missing_field("updated_at"))?,
        })
    }
}
