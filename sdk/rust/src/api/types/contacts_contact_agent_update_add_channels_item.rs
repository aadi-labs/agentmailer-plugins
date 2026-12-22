pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct ContactAgentUpdateAddChannelsItem {
    pub kind: ContactAgentUpdateAddChannelsItemKind,
    #[serde(default)]
    pub value: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub label: Option<String>,
    #[serde(rename = "isPrimary")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub is_primary: Option<bool>,
}

impl ContactAgentUpdateAddChannelsItem {
    pub fn builder() -> ContactAgentUpdateAddChannelsItemBuilder {
        <ContactAgentUpdateAddChannelsItemBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ContactAgentUpdateAddChannelsItemBuilder {
    kind: Option<ContactAgentUpdateAddChannelsItemKind>,
    value: Option<String>,
    label: Option<String>,
    is_primary: Option<bool>,
}

impl ContactAgentUpdateAddChannelsItemBuilder {
    pub fn kind(mut self, value: ContactAgentUpdateAddChannelsItemKind) -> Self {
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

    /// Consumes the builder and constructs a [`ContactAgentUpdateAddChannelsItem`].
    /// This method will fail if any of the following fields are not set:
    /// - [`kind`](ContactAgentUpdateAddChannelsItemBuilder::kind)
    /// - [`value`](ContactAgentUpdateAddChannelsItemBuilder::value)
    pub fn build(self) -> Result<ContactAgentUpdateAddChannelsItem, BuildError> {
        Ok(ContactAgentUpdateAddChannelsItem {
            kind: self.kind.ok_or_else(|| BuildError::missing_field("kind"))?,
            value: self
                .value
                .ok_or_else(|| BuildError::missing_field("value"))?,
            label: self.label,
            is_primary: self.is_primary,
        })
    }
}
