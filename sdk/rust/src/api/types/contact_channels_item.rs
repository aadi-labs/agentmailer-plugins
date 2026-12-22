pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct ContactChannelsItem {
    #[serde(default)]
    pub id: String,
    #[serde(rename = "contactId")]
    #[serde(default)]
    pub contact_id: String,
    pub kind: ContactChannelsItemKind,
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

impl ContactChannelsItem {
    pub fn builder() -> ContactChannelsItemBuilder {
        <ContactChannelsItemBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ContactChannelsItemBuilder {
    id: Option<String>,
    contact_id: Option<String>,
    kind: Option<ContactChannelsItemKind>,
    value: Option<String>,
    label: Option<String>,
    is_primary: Option<bool>,
    created_at: Option<DateTime<FixedOffset>>,
    updated_at: Option<DateTime<FixedOffset>>,
}

impl ContactChannelsItemBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn contact_id(mut self, value: impl Into<String>) -> Self {
        self.contact_id = Some(value.into());
        self
    }

    pub fn kind(mut self, value: ContactChannelsItemKind) -> Self {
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

    /// Consumes the builder and constructs a [`ContactChannelsItem`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](ContactChannelsItemBuilder::id)
    /// - [`contact_id`](ContactChannelsItemBuilder::contact_id)
    /// - [`kind`](ContactChannelsItemBuilder::kind)
    /// - [`value`](ContactChannelsItemBuilder::value)
    /// - [`is_primary`](ContactChannelsItemBuilder::is_primary)
    /// - [`created_at`](ContactChannelsItemBuilder::created_at)
    /// - [`updated_at`](ContactChannelsItemBuilder::updated_at)
    pub fn build(self) -> Result<ContactChannelsItem, BuildError> {
        Ok(ContactChannelsItem {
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
