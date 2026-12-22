pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct GetContactsResponse {
    pub contact: Contact,
}

impl GetContactsResponse {
    pub fn builder() -> GetContactsResponseBuilder {
        <GetContactsResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct GetContactsResponseBuilder {
    contact: Option<Contact>,
}

impl GetContactsResponseBuilder {
    pub fn contact(mut self, value: Contact) -> Self {
        self.contact = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`GetContactsResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`contact`](GetContactsResponseBuilder::contact)
    pub fn build(self) -> Result<GetContactsResponse, BuildError> {
        Ok(GetContactsResponse {
            contact: self
                .contact
                .ok_or_else(|| BuildError::missing_field("contact"))?,
        })
    }
}
