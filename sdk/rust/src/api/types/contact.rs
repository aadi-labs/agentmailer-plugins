pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct Contact {
    #[serde(default)]
    pub id: String,
    #[serde(rename = "organizationId")]
    #[serde(default)]
    pub organization_id: String,
    #[serde(rename = "givenName")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub given_name: Option<String>,
    #[serde(rename = "familyName")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub family_name: Option<String>,
    #[serde(rename = "companyName")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub company_name: Option<String>,
    #[serde(rename = "preferredName")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub preferred_name: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub notes: Option<String>,
    #[serde(rename = "reviewStatus")]
    pub review_status: ContactReviewStatus,
    pub source: ContactSource,
    #[serde(default)]
    pub channels: Vec<ContactChannelsItem>,
    #[serde(rename = "createdAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub created_at: DateTime<FixedOffset>,
    #[serde(rename = "updatedAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub updated_at: DateTime<FixedOffset>,
}

impl Contact {
    pub fn builder() -> ContactBuilder {
        <ContactBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ContactBuilder {
    id: Option<String>,
    organization_id: Option<String>,
    given_name: Option<String>,
    family_name: Option<String>,
    company_name: Option<String>,
    preferred_name: Option<String>,
    notes: Option<String>,
    review_status: Option<ContactReviewStatus>,
    source: Option<ContactSource>,
    channels: Option<Vec<ContactChannelsItem>>,
    created_at: Option<DateTime<FixedOffset>>,
    updated_at: Option<DateTime<FixedOffset>>,
}

impl ContactBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn organization_id(mut self, value: impl Into<String>) -> Self {
        self.organization_id = Some(value.into());
        self
    }

    pub fn given_name(mut self, value: impl Into<String>) -> Self {
        self.given_name = Some(value.into());
        self
    }

    pub fn family_name(mut self, value: impl Into<String>) -> Self {
        self.family_name = Some(value.into());
        self
    }

    pub fn company_name(mut self, value: impl Into<String>) -> Self {
        self.company_name = Some(value.into());
        self
    }

    pub fn preferred_name(mut self, value: impl Into<String>) -> Self {
        self.preferred_name = Some(value.into());
        self
    }

    pub fn notes(mut self, value: impl Into<String>) -> Self {
        self.notes = Some(value.into());
        self
    }

    pub fn review_status(mut self, value: ContactReviewStatus) -> Self {
        self.review_status = Some(value);
        self
    }

    pub fn source(mut self, value: ContactSource) -> Self {
        self.source = Some(value);
        self
    }

    pub fn channels(mut self, value: Vec<ContactChannelsItem>) -> Self {
        self.channels = Some(value);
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

    /// Consumes the builder and constructs a [`Contact`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](ContactBuilder::id)
    /// - [`organization_id`](ContactBuilder::organization_id)
    /// - [`review_status`](ContactBuilder::review_status)
    /// - [`source`](ContactBuilder::source)
    /// - [`channels`](ContactBuilder::channels)
    /// - [`created_at`](ContactBuilder::created_at)
    /// - [`updated_at`](ContactBuilder::updated_at)
    pub fn build(self) -> Result<Contact, BuildError> {
        Ok(Contact {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            organization_id: self
                .organization_id
                .ok_or_else(|| BuildError::missing_field("organization_id"))?,
            given_name: self.given_name,
            family_name: self.family_name,
            company_name: self.company_name,
            preferred_name: self.preferred_name,
            notes: self.notes,
            review_status: self
                .review_status
                .ok_or_else(|| BuildError::missing_field("review_status"))?,
            source: self
                .source
                .ok_or_else(|| BuildError::missing_field("source"))?,
            channels: self
                .channels
                .ok_or_else(|| BuildError::missing_field("channels"))?,
            created_at: self
                .created_at
                .ok_or_else(|| BuildError::missing_field("created_at"))?,
            updated_at: self
                .updated_at
                .ok_or_else(|| BuildError::missing_field("updated_at"))?,
        })
    }
}
