pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct ThreadStateUpdate {
    #[serde(rename = "isRead")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub is_read: Option<bool>,
    #[serde(rename = "isStarred")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub is_starred: Option<bool>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub archived: Option<bool>,
}

impl ThreadStateUpdate {
    pub fn builder() -> ThreadStateUpdateBuilder {
        <ThreadStateUpdateBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ThreadStateUpdateBuilder {
    is_read: Option<bool>,
    is_starred: Option<bool>,
    archived: Option<bool>,
}

impl ThreadStateUpdateBuilder {
    pub fn is_read(mut self, value: bool) -> Self {
        self.is_read = Some(value);
        self
    }

    pub fn is_starred(mut self, value: bool) -> Self {
        self.is_starred = Some(value);
        self
    }

    pub fn archived(mut self, value: bool) -> Self {
        self.archived = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ThreadStateUpdate`].
    pub fn build(self) -> Result<ThreadStateUpdate, BuildError> {
        Ok(ThreadStateUpdate {
            is_read: self.is_read,
            is_starred: self.is_starred,
            archived: self.archived,
        })
    }
}
