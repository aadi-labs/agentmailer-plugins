pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct CallExternalA2AResponse {
    pub task: A2AUnifiedTask,
}

impl CallExternalA2AResponse {
    pub fn builder() -> CallExternalA2AResponseBuilder {
        <CallExternalA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct CallExternalA2AResponseBuilder {
    task: Option<A2AUnifiedTask>,
}

impl CallExternalA2AResponseBuilder {
    pub fn task(mut self, value: A2AUnifiedTask) -> Self {
        self.task = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`CallExternalA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`task`](CallExternalA2AResponseBuilder::task)
    pub fn build(self) -> Result<CallExternalA2AResponse, BuildError> {
        Ok(CallExternalA2AResponse {
            task: self.task.ok_or_else(|| BuildError::missing_field("task"))?,
        })
    }
}
