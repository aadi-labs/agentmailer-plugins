pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ThreadStateUpdateResult {
    #[serde(default)]
    pub thread: ThreadStateUpdateResultThread,
    #[serde(rename = "updatedCount")]
    #[serde(default)]
    pub updated_count: i64,
}

impl ThreadStateUpdateResult {
    pub fn builder() -> ThreadStateUpdateResultBuilder {
        <ThreadStateUpdateResultBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ThreadStateUpdateResultBuilder {
    thread: Option<ThreadStateUpdateResultThread>,
    updated_count: Option<i64>,
}

impl ThreadStateUpdateResultBuilder {
    pub fn thread(mut self, value: ThreadStateUpdateResultThread) -> Self {
        self.thread = Some(value);
        self
    }

    pub fn updated_count(mut self, value: i64) -> Self {
        self.updated_count = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ThreadStateUpdateResult`].
    /// This method will fail if any of the following fields are not set:
    /// - [`thread`](ThreadStateUpdateResultBuilder::thread)
    /// - [`updated_count`](ThreadStateUpdateResultBuilder::updated_count)
    pub fn build(self) -> Result<ThreadStateUpdateResult, BuildError> {
        Ok(ThreadStateUpdateResult {
            thread: self
                .thread
                .ok_or_else(|| BuildError::missing_field("thread"))?,
            updated_count: self
                .updated_count
                .ok_or_else(|| BuildError::missing_field("updated_count"))?,
        })
    }
}
