pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct PeerResolutionEmail {
    #[serde(default)]
    pub available: bool,
    #[serde(default)]
    pub reachable: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub address: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub reason: Option<String>,
}

impl PeerResolutionEmail {
    pub fn builder() -> PeerResolutionEmailBuilder {
        <PeerResolutionEmailBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct PeerResolutionEmailBuilder {
    available: Option<bool>,
    reachable: Option<bool>,
    address: Option<String>,
    reason: Option<String>,
}

impl PeerResolutionEmailBuilder {
    pub fn available(mut self, value: bool) -> Self {
        self.available = Some(value);
        self
    }

    pub fn reachable(mut self, value: bool) -> Self {
        self.reachable = Some(value);
        self
    }

    pub fn address(mut self, value: impl Into<String>) -> Self {
        self.address = Some(value.into());
        self
    }

    pub fn reason(mut self, value: impl Into<String>) -> Self {
        self.reason = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`PeerResolutionEmail`].
    /// This method will fail if any of the following fields are not set:
    /// - [`available`](PeerResolutionEmailBuilder::available)
    /// - [`reachable`](PeerResolutionEmailBuilder::reachable)
    pub fn build(self) -> Result<PeerResolutionEmail, BuildError> {
        Ok(PeerResolutionEmail {
            available: self
                .available
                .ok_or_else(|| BuildError::missing_field("available"))?,
            reachable: self
                .reachable
                .ok_or_else(|| BuildError::missing_field("reachable"))?,
            address: self.address,
            reason: self.reason,
        })
    }
}
