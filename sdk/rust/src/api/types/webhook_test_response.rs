pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct WebhookTestResponse {
    #[serde(rename = "deliveryId")]
    #[serde(default)]
    pub delivery_id: String,
    #[serde(rename = "eventType")]
    pub event_type: WebhookTestResponseEventType,
    #[serde(rename = "sentAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub sent_at: DateTime<FixedOffset>,
}

impl WebhookTestResponse {
    pub fn builder() -> WebhookTestResponseBuilder {
        <WebhookTestResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct WebhookTestResponseBuilder {
    delivery_id: Option<String>,
    event_type: Option<WebhookTestResponseEventType>,
    sent_at: Option<DateTime<FixedOffset>>,
}

impl WebhookTestResponseBuilder {
    pub fn delivery_id(mut self, value: impl Into<String>) -> Self {
        self.delivery_id = Some(value.into());
        self
    }

    pub fn event_type(mut self, value: WebhookTestResponseEventType) -> Self {
        self.event_type = Some(value);
        self
    }

    pub fn sent_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.sent_at = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`WebhookTestResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`delivery_id`](WebhookTestResponseBuilder::delivery_id)
    /// - [`event_type`](WebhookTestResponseBuilder::event_type)
    /// - [`sent_at`](WebhookTestResponseBuilder::sent_at)
    pub fn build(self) -> Result<WebhookTestResponse, BuildError> {
        Ok(WebhookTestResponse {
            delivery_id: self
                .delivery_id
                .ok_or_else(|| BuildError::missing_field("delivery_id"))?,
            event_type: self
                .event_type
                .ok_or_else(|| BuildError::missing_field("event_type"))?,
            sent_at: self
                .sent_at
                .ok_or_else(|| BuildError::missing_field("sent_at"))?,
        })
    }
}
