pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct CancelTaskA2AResponse {
    pub task: A2AUnifiedTask,
}

impl CancelTaskA2AResponse {
    pub fn builder() -> CancelTaskA2AResponseBuilder {
        <CancelTaskA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct CancelTaskA2AResponseBuilder {
    task: Option<A2AUnifiedTask>,
}

impl CancelTaskA2AResponseBuilder {
    pub fn task(mut self, value: A2AUnifiedTask) -> Self {
        self.task = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`CancelTaskA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`task`](CancelTaskA2AResponseBuilder::task)
    pub fn build(self) -> Result<CancelTaskA2AResponse, BuildError> {
        Ok(CancelTaskA2AResponse {
            task: self.task.ok_or_else(|| BuildError::missing_field("task"))?,
        })
    }
}
