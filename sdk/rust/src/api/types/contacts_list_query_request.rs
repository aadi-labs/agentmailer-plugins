pub use crate::prelude::*;

/// Query parameters for list
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ContactsListQueryRequest {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub q: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub limit: Option<i64>,
    #[serde(rename = "pageToken")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub page_token: Option<String>,
}

impl ContactsListQueryRequest {
    pub fn builder() -> ContactsListQueryRequestBuilder {
        <ContactsListQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ContactsListQueryRequestBuilder {
    q: Option<String>,
    limit: Option<i64>,
    page_token: Option<String>,
}

impl ContactsListQueryRequestBuilder {
    pub fn q(mut self, value: impl Into<String>) -> Self {
        self.q = Some(value.into());
        self
    }

    pub fn limit(mut self, value: i64) -> Self {
        self.limit = Some(value);
        self
    }

    pub fn page_token(mut self, value: impl Into<String>) -> Self {
        self.page_token = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`ContactsListQueryRequest`].
    pub fn build(self) -> Result<ContactsListQueryRequest, BuildError> {
        Ok(ContactsListQueryRequest {
            q: self.q,
            limit: self.limit,
            page_token: self.page_token,
        })
    }
}
