pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct LookupContactsResponse {
    #[serde(default)]
    pub contacts: Vec<Contact>,
}

impl LookupContactsResponse {
    pub fn builder() -> LookupContactsResponseBuilder {
        <LookupContactsResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct LookupContactsResponseBuilder {
    contacts: Option<Vec<Contact>>,
}

impl LookupContactsResponseBuilder {
    pub fn contacts(mut self, value: Vec<Contact>) -> Self {
        self.contacts = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`LookupContactsResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`contacts`](LookupContactsResponseBuilder::contacts)
    pub fn build(self) -> Result<LookupContactsResponse, BuildError> {
        Ok(LookupContactsResponse {
            contacts: self
                .contacts
                .ok_or_else(|| BuildError::missing_field("contacts"))?,
        })
    }
}
