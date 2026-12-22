pub use crate::prelude::*;

/// Query parameters for lookup
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct LookupQueryRequest {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub email: Option<String>,
    #[serde(rename = "emailContains")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub email_contains: Option<String>,
    #[serde(rename = "emailDomain")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub email_domain: Option<String>,
    #[serde(rename = "a2aHandle")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub a2a_handle: Option<String>,
    #[serde(rename = "a2aCardUrl")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub a2a_card_url: Option<String>,
}

impl LookupQueryRequest {
    pub fn builder() -> LookupQueryRequestBuilder {
        <LookupQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct LookupQueryRequestBuilder {
    email: Option<String>,
    email_contains: Option<String>,
    email_domain: Option<String>,
    a2a_handle: Option<String>,
    a2a_card_url: Option<String>,
}

impl LookupQueryRequestBuilder {
    pub fn email(mut self, value: impl Into<String>) -> Self {
        self.email = Some(value.into());
        self
    }

    pub fn email_contains(mut self, value: impl Into<String>) -> Self {
        self.email_contains = Some(value.into());
        self
    }

    pub fn email_domain(mut self, value: impl Into<String>) -> Self {
        self.email_domain = Some(value.into());
        self
    }

    pub fn a2a_handle(mut self, value: impl Into<String>) -> Self {
        self.a2a_handle = Some(value.into());
        self
    }

    pub fn a2a_card_url(mut self, value: impl Into<String>) -> Self {
        self.a2a_card_url = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`LookupQueryRequest`].
    pub fn build(self) -> Result<LookupQueryRequest, BuildError> {
        Ok(LookupQueryRequest {
            email: self.email,
            email_contains: self.email_contains,
            email_domain: self.email_domain,
            a2a_handle: self.a2a_handle,
            a2a_card_url: self.a2a_card_url,
        })
    }
}
