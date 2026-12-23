pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct SmartLabelPreviewSample {
    #[serde(rename = "messageId")]
    #[serde(default)]
    pub message_id: String,
    #[serde(rename = "threadId")]
    #[serde(default)]
    pub thread_id: String,
    #[serde(rename = "inboxId")]
    #[serde(default)]
    pub inbox_id: String,
    #[serde(rename = "inboxAddress")]
    #[serde(default)]
    pub inbox_address: String,
    #[serde(default)]
    pub subject: String,
    #[serde(default)]
    pub from: String,
    #[serde(default)]
    pub snippet: String,
    #[serde(rename = "receivedAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub received_at: DateTime<FixedOffset>,
    #[serde(default)]
    #[serde(with = "crate::core::number_serializers")]
    pub probability: f64,
    #[serde(rename = "confidencePercent")]
    #[serde(default)]
    pub confidence_percent: i64,
    #[serde(default)]
    pub matched: bool,
}

impl SmartLabelPreviewSample {
    pub fn builder() -> SmartLabelPreviewSampleBuilder {
        <SmartLabelPreviewSampleBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct SmartLabelPreviewSampleBuilder {
    message_id: Option<String>,
    thread_id: Option<String>,
    inbox_id: Option<String>,
    inbox_address: Option<String>,
    subject: Option<String>,
    from: Option<String>,
    snippet: Option<String>,
    received_at: Option<DateTime<FixedOffset>>,
    probability: Option<f64>,
    confidence_percent: Option<i64>,
    matched: Option<bool>,
}

impl SmartLabelPreviewSampleBuilder {
    pub fn message_id(mut self, value: impl Into<String>) -> Self {
        self.message_id = Some(value.into());
        self
    }

    pub fn thread_id(mut self, value: impl Into<String>) -> Self {
        self.thread_id = Some(value.into());
        self
    }

    pub fn inbox_id(mut self, value: impl Into<String>) -> Self {
        self.inbox_id = Some(value.into());
        self
    }

    pub fn inbox_address(mut self, value: impl Into<String>) -> Self {
        self.inbox_address = Some(value.into());
        self
    }

    pub fn subject(mut self, value: impl Into<String>) -> Self {
        self.subject = Some(value.into());
        self
    }

    pub fn from(mut self, value: impl Into<String>) -> Self {
        self.from = Some(value.into());
        self
    }

    pub fn snippet(mut self, value: impl Into<String>) -> Self {
        self.snippet = Some(value.into());
        self
    }

    pub fn received_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.received_at = Some(value);
        self
    }

    pub fn probability(mut self, value: f64) -> Self {
        self.probability = Some(value);
        self
    }

    pub fn confidence_percent(mut self, value: i64) -> Self {
        self.confidence_percent = Some(value);
        self
    }

    pub fn matched(mut self, value: bool) -> Self {
        self.matched = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`SmartLabelPreviewSample`].
    /// This method will fail if any of the following fields are not set:
    /// - [`message_id`](SmartLabelPreviewSampleBuilder::message_id)
    /// - [`thread_id`](SmartLabelPreviewSampleBuilder::thread_id)
    /// - [`inbox_id`](SmartLabelPreviewSampleBuilder::inbox_id)
    /// - [`inbox_address`](SmartLabelPreviewSampleBuilder::inbox_address)
    /// - [`subject`](SmartLabelPreviewSampleBuilder::subject)
    /// - [`from`](SmartLabelPreviewSampleBuilder::from)
    /// - [`snippet`](SmartLabelPreviewSampleBuilder::snippet)
    /// - [`received_at`](SmartLabelPreviewSampleBuilder::received_at)
    /// - [`probability`](SmartLabelPreviewSampleBuilder::probability)
    /// - [`confidence_percent`](SmartLabelPreviewSampleBuilder::confidence_percent)
    /// - [`matched`](SmartLabelPreviewSampleBuilder::matched)
    pub fn build(self) -> Result<SmartLabelPreviewSample, BuildError> {
        Ok(SmartLabelPreviewSample {
            message_id: self
                .message_id
                .ok_or_else(|| BuildError::missing_field("message_id"))?,
            thread_id: self
                .thread_id
                .ok_or_else(|| BuildError::missing_field("thread_id"))?,
            inbox_id: self
                .inbox_id
                .ok_or_else(|| BuildError::missing_field("inbox_id"))?,
            inbox_address: self
                .inbox_address
                .ok_or_else(|| BuildError::missing_field("inbox_address"))?,
            subject: self
                .subject
                .ok_or_else(|| BuildError::missing_field("subject"))?,
            from: self.from.ok_or_else(|| BuildError::missing_field("from"))?,
            snippet: self
                .snippet
                .ok_or_else(|| BuildError::missing_field("snippet"))?,
            received_at: self
                .received_at
                .ok_or_else(|| BuildError::missing_field("received_at"))?,
            probability: self
                .probability
                .ok_or_else(|| BuildError::missing_field("probability"))?,
            confidence_percent: self
                .confidence_percent
                .ok_or_else(|| BuildError::missing_field("confidence_percent"))?,
            matched: self
                .matched
                .ok_or_else(|| BuildError::missing_field("matched"))?,
        })
    }
}
