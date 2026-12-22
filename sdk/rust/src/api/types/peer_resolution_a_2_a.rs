pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct PeerResolutionA2A {
    #[serde(default)]
    pub available: bool,
    #[serde(default)]
    pub reachable: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub kind: Option<PeerResolutionA2AKind>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub handle: Option<String>,
    #[serde(rename = "cardUrl")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub card_url: Option<String>,
    #[serde(rename = "verifiedDomain")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub verified_domain: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub reason: Option<String>,
}

impl PeerResolutionA2A {
    pub fn builder() -> PeerResolutionA2ABuilder {
        <PeerResolutionA2ABuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct PeerResolutionA2ABuilder {
    available: Option<bool>,
    reachable: Option<bool>,
    kind: Option<PeerResolutionA2AKind>,
    handle: Option<String>,
    card_url: Option<String>,
    verified_domain: Option<String>,
    reason: Option<String>,
}

impl PeerResolutionA2ABuilder {
    pub fn available(mut self, value: bool) -> Self {
        self.available = Some(value);
        self
    }

    pub fn reachable(mut self, value: bool) -> Self {
        self.reachable = Some(value);
        self
    }

    pub fn kind(mut self, value: PeerResolutionA2AKind) -> Self {
        self.kind = Some(value);
        self
    }

    pub fn handle(mut self, value: impl Into<String>) -> Self {
        self.handle = Some(value.into());
        self
    }

    pub fn card_url(mut self, value: impl Into<String>) -> Self {
        self.card_url = Some(value.into());
        self
    }

    pub fn verified_domain(mut self, value: impl Into<String>) -> Self {
        self.verified_domain = Some(value.into());
        self
    }

    pub fn reason(mut self, value: impl Into<String>) -> Self {
        self.reason = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`PeerResolutionA2A`].
    /// This method will fail if any of the following fields are not set:
    /// - [`available`](PeerResolutionA2ABuilder::available)
    /// - [`reachable`](PeerResolutionA2ABuilder::reachable)
    pub fn build(self) -> Result<PeerResolutionA2A, BuildError> {
        Ok(PeerResolutionA2A {
            available: self
                .available
                .ok_or_else(|| BuildError::missing_field("available"))?,
            reachable: self
                .reachable
                .ok_or_else(|| BuildError::missing_field("reachable"))?,
            kind: self.kind,
            handle: self.handle,
            card_url: self.card_url,
            verified_domain: self.verified_domain,
            reason: self.reason,
        })
    }
}
