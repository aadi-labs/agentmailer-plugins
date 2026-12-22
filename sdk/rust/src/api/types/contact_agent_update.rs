pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ContactAgentUpdate {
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
    #[serde(rename = "addChannels")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub add_channels: Option<Vec<ContactAgentUpdateAddChannelsItem>>,
    #[serde(rename = "removeChannelIds")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub remove_channel_ids: Option<Vec<String>>,
}

impl ContactAgentUpdate {
    pub fn builder() -> ContactAgentUpdateBuilder {
        <ContactAgentUpdateBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ContactAgentUpdateBuilder {
    given_name: Option<String>,
    family_name: Option<String>,
    company_name: Option<String>,
    preferred_name: Option<String>,
    notes: Option<String>,
    add_channels: Option<Vec<ContactAgentUpdateAddChannelsItem>>,
    remove_channel_ids: Option<Vec<String>>,
}

impl ContactAgentUpdateBuilder {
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

    pub fn add_channels(mut self, value: Vec<ContactAgentUpdateAddChannelsItem>) -> Self {
        self.add_channels = Some(value);
        self
    }

    pub fn remove_channel_ids(mut self, value: Vec<String>) -> Self {
        self.remove_channel_ids = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ContactAgentUpdate`].
    pub fn build(self) -> Result<ContactAgentUpdate, BuildError> {
        Ok(ContactAgentUpdate {
            given_name: self.given_name,
            family_name: self.family_name,
            company_name: self.company_name,
            preferred_name: self.preferred_name,
            notes: self.notes,
            add_channels: self.add_channels,
            remove_channel_ids: self.remove_channel_ids,
        })
    }
}
