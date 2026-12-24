pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct CreateA2APushConfigRequestAuthentication {
    #[serde(default)]
    pub schemes: Vec<CreateA2APushConfigRequestAuthenticationSchemesItem>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub credentials: Option<String>,
}

impl CreateA2APushConfigRequestAuthentication {
    pub fn builder() -> CreateA2APushConfigRequestAuthenticationBuilder {
        <CreateA2APushConfigRequestAuthenticationBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct CreateA2APushConfigRequestAuthenticationBuilder {
    schemes: Option<Vec<CreateA2APushConfigRequestAuthenticationSchemesItem>>,
    credentials: Option<String>,
}

impl CreateA2APushConfigRequestAuthenticationBuilder {
    pub fn schemes(
        mut self,
        value: Vec<CreateA2APushConfigRequestAuthenticationSchemesItem>,
    ) -> Self {
        self.schemes = Some(value);
        self
    }

    pub fn credentials(mut self, value: impl Into<String>) -> Self {
        self.credentials = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`CreateA2APushConfigRequestAuthentication`].
    /// This method will fail if any of the following fields are not set:
    /// - [`schemes`](CreateA2APushConfigRequestAuthenticationBuilder::schemes)
    pub fn build(self) -> Result<CreateA2APushConfigRequestAuthentication, BuildError> {
        Ok(CreateA2APushConfigRequestAuthentication {
            schemes: self
                .schemes
                .ok_or_else(|| BuildError::missing_field("schemes"))?,
            credentials: self.credentials,
        })
    }
}
