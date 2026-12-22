pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct A2AInvitationPreviewPeersItem {
    #[serde(default)]
    pub handle: String,
    #[serde(default)]
    pub name: String,
    #[serde(default)]
    pub description: String,
    #[serde(rename = "verifiedDomain")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub verified_domain: Option<A2AInvitationPreviewPeersItemVerifiedDomain>,
}

impl A2AInvitationPreviewPeersItem {
    pub fn builder() -> A2AInvitationPreviewPeersItemBuilder {
        <A2AInvitationPreviewPeersItemBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AInvitationPreviewPeersItemBuilder {
    handle: Option<String>,
    name: Option<String>,
    description: Option<String>,
    verified_domain: Option<A2AInvitationPreviewPeersItemVerifiedDomain>,
}

impl A2AInvitationPreviewPeersItemBuilder {
    pub fn handle(mut self, value: impl Into<String>) -> Self {
        self.handle = Some(value.into());
        self
    }

    pub fn name(mut self, value: impl Into<String>) -> Self {
        self.name = Some(value.into());
        self
    }

    pub fn description(mut self, value: impl Into<String>) -> Self {
        self.description = Some(value.into());
        self
    }

    pub fn verified_domain(mut self, value: A2AInvitationPreviewPeersItemVerifiedDomain) -> Self {
        self.verified_domain = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2AInvitationPreviewPeersItem`].
    /// This method will fail if any of the following fields are not set:
    /// - [`handle`](A2AInvitationPreviewPeersItemBuilder::handle)
    /// - [`name`](A2AInvitationPreviewPeersItemBuilder::name)
    /// - [`description`](A2AInvitationPreviewPeersItemBuilder::description)
    pub fn build(self) -> Result<A2AInvitationPreviewPeersItem, BuildError> {
        Ok(A2AInvitationPreviewPeersItem {
            handle: self
                .handle
                .ok_or_else(|| BuildError::missing_field("handle"))?,
            name: self.name.ok_or_else(|| BuildError::missing_field("name"))?,
            description: self
                .description
                .ok_or_else(|| BuildError::missing_field("description"))?,
            verified_domain: self.verified_domain,
        })
    }
}
