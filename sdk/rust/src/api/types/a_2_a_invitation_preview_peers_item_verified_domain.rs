pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct A2AInvitationPreviewPeersItemVerifiedDomain {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub domain: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub verified: Option<bool>,
}

impl A2AInvitationPreviewPeersItemVerifiedDomain {
    pub fn builder() -> A2AInvitationPreviewPeersItemVerifiedDomainBuilder {
        <A2AInvitationPreviewPeersItemVerifiedDomainBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AInvitationPreviewPeersItemVerifiedDomainBuilder {
    domain: Option<String>,
    verified: Option<bool>,
}

impl A2AInvitationPreviewPeersItemVerifiedDomainBuilder {
    pub fn domain(mut self, value: impl Into<String>) -> Self {
        self.domain = Some(value.into());
        self
    }

    pub fn verified(mut self, value: bool) -> Self {
        self.verified = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2AInvitationPreviewPeersItemVerifiedDomain`].
    pub fn build(self) -> Result<A2AInvitationPreviewPeersItemVerifiedDomain, BuildError> {
        Ok(A2AInvitationPreviewPeersItemVerifiedDomain {
            domain: self.domain,
            verified: self.verified,
        })
    }
}
