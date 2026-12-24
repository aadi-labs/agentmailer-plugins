pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct CreatePushConfigA2AResponse {
    #[serde(rename = "pushConfig")]
    #[serde(default)]
    pub push_config: A2APushConfig,
}

impl CreatePushConfigA2AResponse {
    pub fn builder() -> CreatePushConfigA2AResponseBuilder {
        <CreatePushConfigA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct CreatePushConfigA2AResponseBuilder {
    push_config: Option<A2APushConfig>,
}

impl CreatePushConfigA2AResponseBuilder {
    pub fn push_config(mut self, value: A2APushConfig) -> Self {
        self.push_config = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`CreatePushConfigA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`push_config`](CreatePushConfigA2AResponseBuilder::push_config)
    pub fn build(self) -> Result<CreatePushConfigA2AResponse, BuildError> {
        Ok(CreatePushConfigA2AResponse {
            push_config: self
                .push_config
                .ok_or_else(|| BuildError::missing_field("push_config"))?,
        })
    }
}
