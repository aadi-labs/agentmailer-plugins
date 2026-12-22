pub use crate::prelude::*;

/// Query parameters for searchDirectory
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct SearchDirectoryQueryRequest {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub scope: Option<SearchDirectoryA2ARequestScope>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub q: Option<String>,
    #[serde(rename = "verifiedDomain")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub verified_domain: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub limit: Option<i64>,
    #[serde(rename = "pageToken")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub page_token: Option<String>,
}

impl SearchDirectoryQueryRequest {
    pub fn builder() -> SearchDirectoryQueryRequestBuilder {
        <SearchDirectoryQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct SearchDirectoryQueryRequestBuilder {
    scope: Option<SearchDirectoryA2ARequestScope>,
    q: Option<String>,
    verified_domain: Option<String>,
    limit: Option<i64>,
    page_token: Option<String>,
}

impl SearchDirectoryQueryRequestBuilder {
    pub fn scope(mut self, value: SearchDirectoryA2ARequestScope) -> Self {
        self.scope = Some(value);
        self
    }

    pub fn q(mut self, value: impl Into<String>) -> Self {
        self.q = Some(value.into());
        self
    }

    pub fn verified_domain(mut self, value: impl Into<String>) -> Self {
        self.verified_domain = Some(value.into());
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

    /// Consumes the builder and constructs a [`SearchDirectoryQueryRequest`].
    pub fn build(self) -> Result<SearchDirectoryQueryRequest, BuildError> {
        Ok(SearchDirectoryQueryRequest {
            scope: self.scope,
            q: self.q,
            verified_domain: self.verified_domain,
            limit: self.limit,
            page_token: self.page_token,
        })
    }
}
