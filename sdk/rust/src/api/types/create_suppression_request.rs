pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct CreateSuppressionRequest {
    #[serde(default)]
    pub email: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub reason: Option<CreateSuppressionRequestReason>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub note: Option<String>,
}

impl CreateSuppressionRequest {
    pub fn builder() -> CreateSuppressionRequestBuilder {
        <CreateSuppressionRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct CreateSuppressionRequestBuilder {
    email: Option<String>,
    reason: Option<CreateSuppressionRequestReason>,
    note: Option<String>,
}

impl CreateSuppressionRequestBuilder {
    pub fn email(mut self, value: impl Into<String>) -> Self {
        self.email = Some(value.into());
        self
    }

    pub fn reason(mut self, value: CreateSuppressionRequestReason) -> Self {
        self.reason = Some(value);
        self
    }

    pub fn note(mut self, value: impl Into<String>) -> Self {
        self.note = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`CreateSuppressionRequest`].
    /// This method will fail if any of the following fields are not set:
    /// - [`email`](CreateSuppressionRequestBuilder::email)
    pub fn build(self) -> Result<CreateSuppressionRequest, BuildError> {
        Ok(CreateSuppressionRequest {
            email: self
                .email
                .ok_or_else(|| BuildError::missing_field("email"))?,
            reason: self.reason,
            note: self.note,
        })
    }
}
