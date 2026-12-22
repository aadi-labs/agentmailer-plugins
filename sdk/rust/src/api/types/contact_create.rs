pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ContactCreate {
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
    #[serde(skip_serializing_if = "Option::is_none")]
    pub channels: Option<Vec<ContactCreateChannelsItem>>,
}

impl ContactCreate {
    pub fn builder() -> ContactCreateBuilder {
        <ContactCreateBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ContactCreateBuilder {
    given_name: Option<String>,
    family_name: Option<String>,
    company_name: Option<String>,
    preferred_name: Option<String>,
    notes: Option<String>,
    channels: Option<Vec<ContactCreateChannelsItem>>,
}

impl ContactCreateBuilder {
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

    pub fn channels(mut self, value: Vec<ContactCreateChannelsItem>) -> Self {
        self.channels = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ContactCreate`].
    pub fn build(self) -> Result<ContactCreate, BuildError> {
        Ok(ContactCreate {
            given_name: self.given_name,
            family_name: self.family_name,
            company_name: self.company_name,
            preferred_name: self.preferred_name,
            notes: self.notes,
            channels: self.channels,
        })
    }
}
