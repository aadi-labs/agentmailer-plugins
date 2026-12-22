pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct PeerResolutionContactChannelsItem {
    #[serde(default)]
    pub id: String,
    #[serde(rename = "contactId")]
    #[serde(default)]
    pub contact_id: String,
    pub kind: PeerResolutionContactChannelsItemKind,
    #[serde(default)]
    pub value: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub label: Option<String>,
    #[serde(rename = "isPrimary")]
    #[serde(default)]
    pub is_primary: bool,
    #[serde(rename = "createdAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub created_at: DateTime<FixedOffset>,
    #[serde(rename = "updatedAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub updated_at: DateTime<FixedOffset>,
}

impl PeerResolutionContactChannelsItem {
    pub fn builder() -> PeerResolutionContactChannelsItemBuilder {
        <PeerResolutionContactChannelsItemBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct PeerResolutionContactChannelsItemBuilder {
    id: Option<String>,
    contact_id: Option<String>,
    kind: Option<PeerResolutionContactChannelsItemKind>,
    value: Option<String>,
    label: Option<String>,
    is_primary: Option<bool>,
    created_at: Option<DateTime<FixedOffset>>,
    updated_at: Option<DateTime<FixedOffset>>,
}

impl PeerResolutionContactChannelsItemBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn contact_id(mut self, value: impl Into<String>) -> Self {
        self.contact_id = Some(value.into());
        self
    }

    pub fn kind(mut self, value: PeerResolutionContactChannelsItemKind) -> Self {
        self.kind = Some(value);
        self
    }

    pub fn value(mut self, value: impl Into<String>) -> Self {
        self.value = Some(value.into());
        self
    }

    pub fn label(mut self, value: impl Into<String>) -> Self {
        self.label = Some(value.into());
        self
    }

    pub fn is_primary(mut self, value: bool) -> Self {
        self.is_primary = Some(value);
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

    /// Consumes the builder and constructs a [`PeerResolutionContactChannelsItem`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](PeerResolutionContactChannelsItemBuilder::id)
    /// - [`contact_id`](PeerResolutionContactChannelsItemBuilder::contact_id)
    /// - [`kind`](PeerResolutionContactChannelsItemBuilder::kind)
    /// - [`value`](PeerResolutionContactChannelsItemBuilder::value)
    /// - [`is_primary`](PeerResolutionContactChannelsItemBuilder::is_primary)
    /// - [`created_at`](PeerResolutionContactChannelsItemBuilder::created_at)
    /// - [`updated_at`](PeerResolutionContactChannelsItemBuilder::updated_at)
    pub fn build(self) -> Result<PeerResolutionContactChannelsItem, BuildError> {
        Ok(PeerResolutionContactChannelsItem {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            contact_id: self
                .contact_id
                .ok_or_else(|| BuildError::missing_field("contact_id"))?,
            kind: self.kind.ok_or_else(|| BuildError::missing_field("kind"))?,
            value: self
                .value
                .ok_or_else(|| BuildError::missing_field("value"))?,
            label: self.label,
            is_primary: self
                .is_primary
                .ok_or_else(|| BuildError::missing_field("is_primary"))?,
            created_at: self
                .created_at
                .ok_or_else(|| BuildError::missing_field("created_at"))?,
            updated_at: self
                .updated_at
                .ok_or_else(|| BuildError::missing_field("updated_at"))?,
        })
    }
}
