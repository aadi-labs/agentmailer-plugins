pub use crate::prelude::*;

/// Query parameters for resolve
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ResolveQueryRequest {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub email: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub handle: Option<String>,
    #[serde(rename = "contactId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub contact_id: Option<String>,
    #[serde(rename = "inboxId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub inbox_id: Option<String>,
}

impl ResolveQueryRequest {
    pub fn builder() -> ResolveQueryRequestBuilder {
        <ResolveQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ResolveQueryRequestBuilder {
    email: Option<String>,
    handle: Option<String>,
    contact_id: Option<String>,
    inbox_id: Option<String>,
}

impl ResolveQueryRequestBuilder {
    pub fn email(mut self, value: impl Into<String>) -> Self {
        self.email = Some(value.into());
        self
    }

    pub fn handle(mut self, value: impl Into<String>) -> Self {
        self.handle = Some(value.into());
        self
    }

    pub fn contact_id(mut self, value: impl Into<String>) -> Self {
        self.contact_id = Some(value.into());
        self
    }

    pub fn inbox_id(mut self, value: impl Into<String>) -> Self {
        self.inbox_id = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`ResolveQueryRequest`].
    pub fn build(self) -> Result<ResolveQueryRequest, BuildError> {
        Ok(ResolveQueryRequest {
            email: self.email,
            handle: self.handle,
            contact_id: self.contact_id,
            inbox_id: self.inbox_id,
        })
    }
}
