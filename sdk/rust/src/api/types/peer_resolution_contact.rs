pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct PeerResolutionContact {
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
    pub review_status: PeerResolutionContactReviewStatus,
    pub source: PeerResolutionContactSource,
    #[serde(default)]
    pub channels: Vec<PeerResolutionContactChannelsItem>,
    #[serde(rename = "createdAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub created_at: DateTime<FixedOffset>,
    #[serde(rename = "updatedAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub updated_at: DateTime<FixedOffset>,
}

impl PeerResolutionContact {
    pub fn builder() -> PeerResolutionContactBuilder {
        <PeerResolutionContactBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct PeerResolutionContactBuilder {
    id: Option<String>,
    organization_id: Option<String>,
    given_name: Option<String>,
    family_name: Option<String>,
    company_name: Option<String>,
    preferred_name: Option<String>,
    notes: Option<String>,
    review_status: Option<PeerResolutionContactReviewStatus>,
    source: Option<PeerResolutionContactSource>,
    channels: Option<Vec<PeerResolutionContactChannelsItem>>,
    created_at: Option<DateTime<FixedOffset>>,
    updated_at: Option<DateTime<FixedOffset>>,
}

impl PeerResolutionContactBuilder {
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

    pub fn review_status(mut self, value: PeerResolutionContactReviewStatus) -> Self {
        self.review_status = Some(value);
        self
    }

    pub fn source(mut self, value: PeerResolutionContactSource) -> Self {
        self.source = Some(value);
        self
    }

    pub fn channels(mut self, value: Vec<PeerResolutionContactChannelsItem>) -> Self {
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

    /// Consumes the builder and constructs a [`PeerResolutionContact`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](PeerResolutionContactBuilder::id)
    /// - [`organization_id`](PeerResolutionContactBuilder::organization_id)
    /// - [`review_status`](PeerResolutionContactBuilder::review_status)
    /// - [`source`](PeerResolutionContactBuilder::source)
    /// - [`channels`](PeerResolutionContactBuilder::channels)
    /// - [`created_at`](PeerResolutionContactBuilder::created_at)
    /// - [`updated_at`](PeerResolutionContactBuilder::updated_at)
    pub fn build(self) -> Result<PeerResolutionContact, BuildError> {
        Ok(PeerResolutionContact {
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
