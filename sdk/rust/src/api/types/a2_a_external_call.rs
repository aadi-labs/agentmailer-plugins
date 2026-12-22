pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct A2AExternalCall {
    #[serde(rename = "targetCardUrl")]
    #[serde(default)]
    pub target_card_url: String,
    pub message: A2AExternalCallMessage,
    #[serde(rename = "contextId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub context_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub metadata: Option<HashMap<String, Option<A2AExternalCallSchema0>>>,
    #[serde(rename = "remoteAuthorization")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub remote_authorization: Option<String>,
}

impl A2AExternalCall {
    pub fn builder() -> A2AExternalCallBuilder {
        <A2AExternalCallBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AExternalCallBuilder {
    target_card_url: Option<String>,
    message: Option<A2AExternalCallMessage>,
    context_id: Option<String>,
    metadata: Option<HashMap<String, Option<A2AExternalCallSchema0>>>,
    remote_authorization: Option<String>,
}

impl A2AExternalCallBuilder {
    pub fn target_card_url(mut self, value: impl Into<String>) -> Self {
        self.target_card_url = Some(value.into());
        self
    }

    pub fn message(mut self, value: A2AExternalCallMessage) -> Self {
        self.message = Some(value);
        self
    }

    pub fn context_id(mut self, value: impl Into<String>) -> Self {
        self.context_id = Some(value.into());
        self
    }

    pub fn metadata(mut self, value: HashMap<String, Option<A2AExternalCallSchema0>>) -> Self {
        self.metadata = Some(value);
        self
    }

    pub fn remote_authorization(mut self, value: impl Into<String>) -> Self {
        self.remote_authorization = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`A2AExternalCall`].
    /// This method will fail if any of the following fields are not set:
    /// - [`target_card_url`](A2AExternalCallBuilder::target_card_url)
    /// - [`message`](A2AExternalCallBuilder::message)
    pub fn build(self) -> Result<A2AExternalCall, BuildError> {
        Ok(A2AExternalCall {
            target_card_url: self
                .target_card_url
                .ok_or_else(|| BuildError::missing_field("target_card_url"))?,
            message: self
                .message
                .ok_or_else(|| BuildError::missing_field("message"))?,
            context_id: self.context_id,
            metadata: self.metadata,
            remote_authorization: self.remote_authorization,
        })
    }
}
