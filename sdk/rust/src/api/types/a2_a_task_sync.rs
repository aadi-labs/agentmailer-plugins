pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct A2ATaskSync {
    #[serde(rename = "remoteAuthorization")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub remote_authorization: Option<String>,
    #[serde(rename = "historyLength")]
    #[serde(skip)]
    pub history_length: Option<i64>,
}

impl A2ATaskSync {
    pub fn builder() -> A2ATaskSyncBuilder {
        <A2ATaskSyncBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2ATaskSyncBuilder {
    remote_authorization: Option<String>,
    history_length: Option<i64>,
}

impl A2ATaskSyncBuilder {
    pub fn remote_authorization(mut self, value: impl Into<String>) -> Self {
        self.remote_authorization = Some(value.into());
        self
    }

    pub fn history_length(mut self, value: i64) -> Self {
        self.history_length = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2ATaskSync`].
    pub fn build(self) -> Result<A2ATaskSync, BuildError> {
        Ok(A2ATaskSync {
            remote_authorization: self.remote_authorization,
            history_length: self.history_length,
        })
    }
}
