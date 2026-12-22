pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct ContactCreateChannelsItem {
    pub kind: ContactCreateChannelsItemKind,
    #[serde(default)]
    pub value: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub label: Option<String>,
    #[serde(rename = "isPrimary")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub is_primary: Option<bool>,
}

impl ContactCreateChannelsItem {
    pub fn builder() -> ContactCreateChannelsItemBuilder {
        <ContactCreateChannelsItemBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ContactCreateChannelsItemBuilder {
    kind: Option<ContactCreateChannelsItemKind>,
    value: Option<String>,
    label: Option<String>,
    is_primary: Option<bool>,
}

impl ContactCreateChannelsItemBuilder {
    pub fn kind(mut self, value: ContactCreateChannelsItemKind) -> Self {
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

    /// Consumes the builder and constructs a [`ContactCreateChannelsItem`].
    /// This method will fail if any of the following fields are not set:
    /// - [`kind`](ContactCreateChannelsItemBuilder::kind)
    /// - [`value`](ContactCreateChannelsItemBuilder::value)
    pub fn build(self) -> Result<ContactCreateChannelsItem, BuildError> {
        Ok(ContactCreateChannelsItem {
            kind: self.kind.ok_or_else(|| BuildError::missing_field("kind"))?,
            value: self
                .value
                .ok_or_else(|| BuildError::missing_field("value"))?,
            label: self.label,
            is_primary: self.is_primary,
        })
    }
}
