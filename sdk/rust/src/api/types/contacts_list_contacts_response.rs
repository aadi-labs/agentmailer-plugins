pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ListContactsResponse {
    #[serde(default)]
    pub contacts: Vec<Contact>,
    #[serde(rename = "nextPageToken")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub next_page_token: Option<String>,
}

impl ListContactsResponse {
    pub fn builder() -> ListContactsResponseBuilder {
        <ListContactsResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ListContactsResponseBuilder {
    contacts: Option<Vec<Contact>>,
    next_page_token: Option<String>,
}

impl ListContactsResponseBuilder {
    pub fn contacts(mut self, value: Vec<Contact>) -> Self {
        self.contacts = Some(value);
        self
    }

    pub fn next_page_token(mut self, value: impl Into<String>) -> Self {
        self.next_page_token = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`ListContactsResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`contacts`](ListContactsResponseBuilder::contacts)
    pub fn build(self) -> Result<ListContactsResponse, BuildError> {
        Ok(ListContactsResponse {
            contacts: self
                .contacts
                .ok_or_else(|| BuildError::missing_field("contacts"))?,
            next_page_token: self.next_page_token,
        })
    }
}
