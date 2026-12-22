pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct UpdateStateMessagesResponse {
    pub message: Message,
}

impl UpdateStateMessagesResponse {
    pub fn builder() -> UpdateStateMessagesResponseBuilder {
        <UpdateStateMessagesResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct UpdateStateMessagesResponseBuilder {
    message: Option<Message>,
}

impl UpdateStateMessagesResponseBuilder {
    pub fn message(mut self, value: Message) -> Self {
        self.message = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`UpdateStateMessagesResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`message`](UpdateStateMessagesResponseBuilder::message)
    pub fn build(self) -> Result<UpdateStateMessagesResponse, BuildError> {
        Ok(UpdateStateMessagesResponse {
            message: self
                .message
                .ok_or_else(|| BuildError::missing_field("message"))?,
        })
    }
}
