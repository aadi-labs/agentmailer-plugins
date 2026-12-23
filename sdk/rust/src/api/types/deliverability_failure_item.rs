pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct DeliverabilityFailureItem {
    #[serde(default)]
    pub id: String,
    #[serde(rename = "messageId")]
    #[serde(default)]
    pub message_id: String,
    #[serde(rename = "inboxId")]
    #[serde(default)]
    pub inbox_id: String,
    pub status: DeliverabilityFailureItemStatus,
    #[serde(rename = "recipientEmail")]
    #[serde(default)]
    pub recipient_email: String,
    #[serde(rename = "recipientDomain")]
    #[serde(default)]
    pub recipient_domain: String,
    #[serde(rename = "bounceType")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub bounce_type: Option<String>,
    #[serde(rename = "bounceSubType")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub bounce_sub_type: Option<String>,
    #[serde(rename = "smtpStatus")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub smtp_status: Option<String>,
    #[serde(rename = "diagnosticCode")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub diagnostic_code: Option<String>,
    #[serde(rename = "feedbackType")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub feedback_type: Option<String>,
    #[serde(rename = "occurredAt")]
    #[serde(default)]
    pub occurred_at: String,
}

impl DeliverabilityFailureItem {
    pub fn builder() -> DeliverabilityFailureItemBuilder {
        <DeliverabilityFailureItemBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct DeliverabilityFailureItemBuilder {
    id: Option<String>,
    message_id: Option<String>,
    inbox_id: Option<String>,
    status: Option<DeliverabilityFailureItemStatus>,
    recipient_email: Option<String>,
    recipient_domain: Option<String>,
    bounce_type: Option<String>,
    bounce_sub_type: Option<String>,
    smtp_status: Option<String>,
    diagnostic_code: Option<String>,
    feedback_type: Option<String>,
    occurred_at: Option<String>,
}

impl DeliverabilityFailureItemBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn message_id(mut self, value: impl Into<String>) -> Self {
        self.message_id = Some(value.into());
        self
    }

    pub fn inbox_id(mut self, value: impl Into<String>) -> Self {
        self.inbox_id = Some(value.into());
        self
    }

    pub fn status(mut self, value: DeliverabilityFailureItemStatus) -> Self {
        self.status = Some(value);
        self
    }

    pub fn recipient_email(mut self, value: impl Into<String>) -> Self {
        self.recipient_email = Some(value.into());
        self
    }

    pub fn recipient_domain(mut self, value: impl Into<String>) -> Self {
        self.recipient_domain = Some(value.into());
        self
    }

    pub fn bounce_type(mut self, value: impl Into<String>) -> Self {
        self.bounce_type = Some(value.into());
        self
    }

    pub fn bounce_sub_type(mut self, value: impl Into<String>) -> Self {
        self.bounce_sub_type = Some(value.into());
        self
    }

    pub fn smtp_status(mut self, value: impl Into<String>) -> Self {
        self.smtp_status = Some(value.into());
        self
    }

    pub fn diagnostic_code(mut self, value: impl Into<String>) -> Self {
        self.diagnostic_code = Some(value.into());
        self
    }

    pub fn feedback_type(mut self, value: impl Into<String>) -> Self {
        self.feedback_type = Some(value.into());
        self
    }

    pub fn occurred_at(mut self, value: impl Into<String>) -> Self {
        self.occurred_at = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`DeliverabilityFailureItem`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](DeliverabilityFailureItemBuilder::id)
    /// - [`message_id`](DeliverabilityFailureItemBuilder::message_id)
    /// - [`inbox_id`](DeliverabilityFailureItemBuilder::inbox_id)
    /// - [`status`](DeliverabilityFailureItemBuilder::status)
    /// - [`recipient_email`](DeliverabilityFailureItemBuilder::recipient_email)
    /// - [`recipient_domain`](DeliverabilityFailureItemBuilder::recipient_domain)
    /// - [`occurred_at`](DeliverabilityFailureItemBuilder::occurred_at)
    pub fn build(self) -> Result<DeliverabilityFailureItem, BuildError> {
        Ok(DeliverabilityFailureItem {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            message_id: self
                .message_id
                .ok_or_else(|| BuildError::missing_field("message_id"))?,
            inbox_id: self
                .inbox_id
                .ok_or_else(|| BuildError::missing_field("inbox_id"))?,
            status: self
                .status
                .ok_or_else(|| BuildError::missing_field("status"))?,
            recipient_email: self
                .recipient_email
                .ok_or_else(|| BuildError::missing_field("recipient_email"))?,
            recipient_domain: self
                .recipient_domain
                .ok_or_else(|| BuildError::missing_field("recipient_domain"))?,
            bounce_type: self.bounce_type,
            bounce_sub_type: self.bounce_sub_type,
            smtp_status: self.smtp_status,
            diagnostic_code: self.diagnostic_code,
            feedback_type: self.feedback_type,
            occurred_at: self
                .occurred_at
                .ok_or_else(|| BuildError::missing_field("occurred_at"))?,
        })
    }
}
