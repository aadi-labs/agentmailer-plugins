pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct GetTaskA2AResponse {
    pub task: A2AUnifiedTask,
}

impl GetTaskA2AResponse {
    pub fn builder() -> GetTaskA2AResponseBuilder {
        <GetTaskA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct GetTaskA2AResponseBuilder {
    task: Option<A2AUnifiedTask>,
}

impl GetTaskA2AResponseBuilder {
    pub fn task(mut self, value: A2AUnifiedTask) -> Self {
        self.task = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`GetTaskA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`task`](GetTaskA2AResponseBuilder::task)
    pub fn build(self) -> Result<GetTaskA2AResponse, BuildError> {
        Ok(GetTaskA2AResponse {
            task: self.task.ok_or_else(|| BuildError::missing_field("task"))?,
        })
    }
}
