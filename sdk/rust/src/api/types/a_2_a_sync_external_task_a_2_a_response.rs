pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct SyncExternalTaskA2AResponse {
    pub task: A2AUnifiedTask,
}

impl SyncExternalTaskA2AResponse {
    pub fn builder() -> SyncExternalTaskA2AResponseBuilder {
        <SyncExternalTaskA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct SyncExternalTaskA2AResponseBuilder {
    task: Option<A2AUnifiedTask>,
}

impl SyncExternalTaskA2AResponseBuilder {
    pub fn task(mut self, value: A2AUnifiedTask) -> Self {
        self.task = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`SyncExternalTaskA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`task`](SyncExternalTaskA2AResponseBuilder::task)
    pub fn build(self) -> Result<SyncExternalTaskA2AResponse, BuildError> {
        Ok(SyncExternalTaskA2AResponse {
            task: self.task.ok_or_else(|| BuildError::missing_field("task"))?,
        })
    }
}
