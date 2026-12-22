pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct UpdateContactsResponse {
    pub contact: Contact,
}

impl UpdateContactsResponse {
    pub fn builder() -> UpdateContactsResponseBuilder {
        <UpdateContactsResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct UpdateContactsResponseBuilder {
    contact: Option<Contact>,
}

impl UpdateContactsResponseBuilder {
    pub fn contact(mut self, value: Contact) -> Self {
        self.contact = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`UpdateContactsResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`contact`](UpdateContactsResponseBuilder::contact)
    pub fn build(self) -> Result<UpdateContactsResponse, BuildError> {
        Ok(UpdateContactsResponse {
            contact: self
                .contact
                .ok_or_else(|| BuildError::missing_field("contact"))?,
        })
    }
}
