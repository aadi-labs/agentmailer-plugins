pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct CreateContactsResponse {
    pub contact: Contact,
}

impl CreateContactsResponse {
    pub fn builder() -> CreateContactsResponseBuilder {
        <CreateContactsResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct CreateContactsResponseBuilder {
    contact: Option<Contact>,
}

impl CreateContactsResponseBuilder {
    pub fn contact(mut self, value: Contact) -> Self {
        self.contact = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`CreateContactsResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`contact`](CreateContactsResponseBuilder::contact)
    pub fn build(self) -> Result<CreateContactsResponse, BuildError> {
        Ok(CreateContactsResponse {
            contact: self
                .contact
                .ok_or_else(|| BuildError::missing_field("contact"))?,
        })
    }
}
