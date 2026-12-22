pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct RenameContextA2AResponse {
    #[serde(default)]
    pub context: A2AContextSummary,
}

impl RenameContextA2AResponse {
    pub fn builder() -> RenameContextA2AResponseBuilder {
        <RenameContextA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct RenameContextA2AResponseBuilder {
    context: Option<A2AContextSummary>,
}

impl RenameContextA2AResponseBuilder {
    pub fn context(mut self, value: A2AContextSummary) -> Self {
        self.context = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`RenameContextA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`context`](RenameContextA2AResponseBuilder::context)
    pub fn build(self) -> Result<RenameContextA2AResponse, BuildError> {
        Ok(RenameContextA2AResponse {
            context: self
                .context
                .ok_or_else(|| BuildError::missing_field("context"))?,
        })
    }
}
