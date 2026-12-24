pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ListPushConfigsA2AResponse {
    #[serde(rename = "pushConfigs")]
    #[serde(default)]
    pub push_configs: Vec<A2APushConfig>,
}

impl ListPushConfigsA2AResponse {
    pub fn builder() -> ListPushConfigsA2AResponseBuilder {
        <ListPushConfigsA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ListPushConfigsA2AResponseBuilder {
    push_configs: Option<Vec<A2APushConfig>>,
}

impl ListPushConfigsA2AResponseBuilder {
    pub fn push_configs(mut self, value: Vec<A2APushConfig>) -> Self {
        self.push_configs = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ListPushConfigsA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`push_configs`](ListPushConfigsA2AResponseBuilder::push_configs)
    pub fn build(self) -> Result<ListPushConfigsA2AResponse, BuildError> {
        Ok(ListPushConfigsA2AResponse {
            push_configs: self
                .push_configs
                .ok_or_else(|| BuildError::missing_field("push_configs"))?,
        })
    }
}
