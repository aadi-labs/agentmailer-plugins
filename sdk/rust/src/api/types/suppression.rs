pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct Suppression {
    #[serde(default)]
    pub id: String,
    #[serde(rename = "organizationId")]
    #[serde(default)]
    pub organization_id: String,
    #[serde(default)]
    pub email: String,
    pub reason: SuppressionReason,
    #[serde(rename = "bounceSubType")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub bounce_sub_type: Option<String>,
    #[serde(rename = "diagnosticCode")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub diagnostic_code: Option<String>,
    #[serde(rename = "sourceMessageId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub source_message_id: Option<String>,
    #[serde(rename = "sourceInboxId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub source_inbox_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub note: Option<String>,
    #[serde(rename = "createdAt")]
    #[serde(default)]
    pub created_at: String,
    #[serde(rename = "updatedAt")]
    #[serde(default)]
    pub updated_at: String,
}

impl Suppression {
    pub fn builder() -> SuppressionBuilder {
        <SuppressionBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct SuppressionBuilder {
    id: Option<String>,
    organization_id: Option<String>,
    email: Option<String>,
    reason: Option<SuppressionReason>,
    bounce_sub_type: Option<String>,
    diagnostic_code: Option<String>,
    source_message_id: Option<String>,
    source_inbox_id: Option<String>,
    note: Option<String>,
    created_at: Option<String>,
    updated_at: Option<String>,
}

impl SuppressionBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn organization_id(mut self, value: impl Into<String>) -> Self {
        self.organization_id = Some(value.into());
        self
    }

    pub fn email(mut self, value: impl Into<String>) -> Self {
        self.email = Some(value.into());
        self
    }

    pub fn reason(mut self, value: SuppressionReason) -> Self {
        self.reason = Some(value);
        self
    }

    pub fn bounce_sub_type(mut self, value: impl Into<String>) -> Self {
        self.bounce_sub_type = Some(value.into());
        self
    }

    pub fn diagnostic_code(mut self, value: impl Into<String>) -> Self {
        self.diagnostic_code = Some(value.into());
        self
    }

    pub fn source_message_id(mut self, value: impl Into<String>) -> Self {
        self.source_message_id = Some(value.into());
        self
    }

    pub fn source_inbox_id(mut self, value: impl Into<String>) -> Self {
        self.source_inbox_id = Some(value.into());
        self
    }

    pub fn note(mut self, value: impl Into<String>) -> Self {
        self.note = Some(value.into());
        self
    }

    pub fn created_at(mut self, value: impl Into<String>) -> Self {
        self.created_at = Some(value.into());
        self
    }

    pub fn updated_at(mut self, value: impl Into<String>) -> Self {
        self.updated_at = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`Suppression`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](SuppressionBuilder::id)
    /// - [`organization_id`](SuppressionBuilder::organization_id)
    /// - [`email`](SuppressionBuilder::email)
    /// - [`reason`](SuppressionBuilder::reason)
    /// - [`created_at`](SuppressionBuilder::created_at)
    /// - [`updated_at`](SuppressionBuilder::updated_at)
    pub fn build(self) -> Result<Suppression, BuildError> {
        Ok(Suppression {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            organization_id: self
                .organization_id
                .ok_or_else(|| BuildError::missing_field("organization_id"))?,
            email: self
                .email
                .ok_or_else(|| BuildError::missing_field("email"))?,
            reason: self
                .reason
                .ok_or_else(|| BuildError::missing_field("reason"))?,
            bounce_sub_type: self.bounce_sub_type,
            diagnostic_code: self.diagnostic_code,
            source_message_id: self.source_message_id,
            source_inbox_id: self.source_inbox_id,
            note: self.note,
            created_at: self
                .created_at
                .ok_or_else(|| BuildError::missing_field("created_at"))?,
            updated_at: self
                .updated_at
                .ok_or_else(|| BuildError::missing_field("updated_at"))?,
        })
    }
}
