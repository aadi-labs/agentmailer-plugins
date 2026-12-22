pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct GetContextA2AResponse {
    #[serde(default)]
    pub context: A2AContextDetail,
}

impl GetContextA2AResponse {
    pub fn builder() -> GetContextA2AResponseBuilder {
        <GetContextA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct GetContextA2AResponseBuilder {
    context: Option<A2AContextDetail>,
}

impl GetContextA2AResponseBuilder {
    pub fn context(mut self, value: A2AContextDetail) -> Self {
        self.context = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`GetContextA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`context`](GetContextA2AResponseBuilder::context)
    pub fn build(self) -> Result<GetContextA2AResponse, BuildError> {
        Ok(GetContextA2AResponse {
            context: self
                .context
                .ok_or_else(|| BuildError::missing_field("context"))?,
        })
    }
}
