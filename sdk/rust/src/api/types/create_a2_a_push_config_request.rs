pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct CreateA2APushConfigRequest {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub id: Option<String>,
    #[serde(default)]
    pub url: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub token: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub authentication: Option<CreateA2APushConfigRequestAuthentication>,
}

impl CreateA2APushConfigRequest {
    pub fn builder() -> CreateA2APushConfigRequestBuilder {
        <CreateA2APushConfigRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct CreateA2APushConfigRequestBuilder {
    id: Option<String>,
    url: Option<String>,
    token: Option<String>,
    authentication: Option<CreateA2APushConfigRequestAuthentication>,
}

impl CreateA2APushConfigRequestBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn url(mut self, value: impl Into<String>) -> Self {
        self.url = Some(value.into());
        self
    }

    pub fn token(mut self, value: impl Into<String>) -> Self {
        self.token = Some(value.into());
        self
    }

    pub fn authentication(mut self, value: CreateA2APushConfigRequestAuthentication) -> Self {
        self.authentication = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`CreateA2APushConfigRequest`].
    /// This method will fail if any of the following fields are not set:
    /// - [`url`](CreateA2APushConfigRequestBuilder::url)
    pub fn build(self) -> Result<CreateA2APushConfigRequest, BuildError> {
        Ok(CreateA2APushConfigRequest {
            id: self.id,
            url: self.url.ok_or_else(|| BuildError::missing_field("url"))?,
            token: self.token,
            authentication: self.authentication,
        })
    }
}
