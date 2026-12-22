pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct WebhookTestRequest {
    #[serde(rename = "eventType")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub event_type: Option<WebhookTestRequestEventType>,
}

impl WebhookTestRequest {
    pub fn builder() -> WebhookTestRequestBuilder {
        <WebhookTestRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct WebhookTestRequestBuilder {
    event_type: Option<WebhookTestRequestEventType>,
}

impl WebhookTestRequestBuilder {
    pub fn event_type(mut self, value: WebhookTestRequestEventType) -> Self {
        self.event_type = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`WebhookTestRequest`].
    pub fn build(self) -> Result<WebhookTestRequest, BuildError> {
        Ok(WebhookTestRequest {
            event_type: self.event_type,
        })
    }
}
