pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct ListTasksA2AResponse {
    #[serde(default)]
    pub tasks: Vec<A2AUnifiedTask>,
    #[serde(rename = "nextPageToken")]
    #[serde(default)]
    pub next_page_token: String,
}

impl ListTasksA2AResponse {
    pub fn builder() -> ListTasksA2AResponseBuilder {
        <ListTasksA2AResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ListTasksA2AResponseBuilder {
    tasks: Option<Vec<A2AUnifiedTask>>,
    next_page_token: Option<String>,
}

impl ListTasksA2AResponseBuilder {
    pub fn tasks(mut self, value: Vec<A2AUnifiedTask>) -> Self {
        self.tasks = Some(value);
        self
    }

    pub fn next_page_token(mut self, value: impl Into<String>) -> Self {
        self.next_page_token = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`ListTasksA2AResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`tasks`](ListTasksA2AResponseBuilder::tasks)
    /// - [`next_page_token`](ListTasksA2AResponseBuilder::next_page_token)
    pub fn build(self) -> Result<ListTasksA2AResponse, BuildError> {
        Ok(ListTasksA2AResponse {
            tasks: self
                .tasks
                .ok_or_else(|| BuildError::missing_field("tasks"))?,
            next_page_token: self
                .next_page_token
                .ok_or_else(|| BuildError::missing_field("next_page_token"))?,
        })
    }
}
