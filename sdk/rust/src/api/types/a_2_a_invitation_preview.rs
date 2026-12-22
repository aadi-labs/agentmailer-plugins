pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct A2AInvitationPreview {
    pub status: A2AInvitationPreviewStatus,
    #[serde(rename = "expiresAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub expires_at: DateTime<FixedOffset>,
    #[serde(rename = "boundEmailMasked")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub bound_email_masked: Option<String>,
    #[serde(default)]
    pub peers: Vec<A2AInvitationPreviewPeersItem>,
}

impl A2AInvitationPreview {
    pub fn builder() -> A2AInvitationPreviewBuilder {
        <A2AInvitationPreviewBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AInvitationPreviewBuilder {
    status: Option<A2AInvitationPreviewStatus>,
    expires_at: Option<DateTime<FixedOffset>>,
    bound_email_masked: Option<String>,
    peers: Option<Vec<A2AInvitationPreviewPeersItem>>,
}

impl A2AInvitationPreviewBuilder {
    pub fn status(mut self, value: A2AInvitationPreviewStatus) -> Self {
        self.status = Some(value);
        self
    }

    pub fn expires_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.expires_at = Some(value);
        self
    }

    pub fn bound_email_masked(mut self, value: impl Into<String>) -> Self {
        self.bound_email_masked = Some(value.into());
        self
    }

    pub fn peers(mut self, value: Vec<A2AInvitationPreviewPeersItem>) -> Self {
        self.peers = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2AInvitationPreview`].
    /// This method will fail if any of the following fields are not set:
    /// - [`status`](A2AInvitationPreviewBuilder::status)
    /// - [`expires_at`](A2AInvitationPreviewBuilder::expires_at)
    /// - [`peers`](A2AInvitationPreviewBuilder::peers)
    pub fn build(self) -> Result<A2AInvitationPreview, BuildError> {
        Ok(A2AInvitationPreview {
            status: self
                .status
                .ok_or_else(|| BuildError::missing_field("status"))?,
            expires_at: self
                .expires_at
                .ok_or_else(|| BuildError::missing_field("expires_at"))?,
            bound_email_masked: self.bound_email_masked,
            peers: self
                .peers
                .ok_or_else(|| BuildError::missing_field("peers"))?,
        })
    }
}
