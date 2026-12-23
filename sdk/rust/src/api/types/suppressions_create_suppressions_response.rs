pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct CreateSuppressionsResponse {
    pub suppression: Suppression,
}

impl CreateSuppressionsResponse {
    pub fn builder() -> CreateSuppressionsResponseBuilder {
        <CreateSuppressionsResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct CreateSuppressionsResponseBuilder {
    suppression: Option<Suppression>,
}

impl CreateSuppressionsResponseBuilder {
    pub fn suppression(mut self, value: Suppression) -> Self {
        self.suppression = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`CreateSuppressionsResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`suppression`](CreateSuppressionsResponseBuilder::suppression)
    pub fn build(self) -> Result<CreateSuppressionsResponse, BuildError> {
        Ok(CreateSuppressionsResponse {
            suppression: self
                .suppression
                .ok_or_else(|| BuildError::missing_field("suppression"))?,
        })
    }
}
