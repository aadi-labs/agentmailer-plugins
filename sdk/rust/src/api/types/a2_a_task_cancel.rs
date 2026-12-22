pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct A2ATaskCancel {
    #[serde(rename = "remoteAuthorization")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub remote_authorization: Option<String>,
}

impl A2ATaskCancel {
    pub fn builder() -> A2ATaskCancelBuilder {
        <A2ATaskCancelBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2ATaskCancelBuilder {
    remote_authorization: Option<String>,
}

impl A2ATaskCancelBuilder {
    pub fn remote_authorization(mut self, value: impl Into<String>) -> Self {
        self.remote_authorization = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`A2ATaskCancel`].
    pub fn build(self) -> Result<A2ATaskCancel, BuildError> {
        Ok(A2ATaskCancel {
            remote_authorization: self.remote_authorization,
        })
    }
}
