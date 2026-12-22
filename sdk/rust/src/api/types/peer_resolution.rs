pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, Hash)]
pub struct PeerResolution {
    #[serde(rename = "preferredChannel")]
    pub preferred_channel: PeerResolutionPreferredChannel,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub a2a: Option<PeerResolutionA2A>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub email: Option<PeerResolutionEmail>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub contact: Option<PeerResolutionContact>,
}

impl PeerResolution {
    pub fn builder() -> PeerResolutionBuilder {
        <PeerResolutionBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct PeerResolutionBuilder {
    preferred_channel: Option<PeerResolutionPreferredChannel>,
    a2a: Option<PeerResolutionA2A>,
    email: Option<PeerResolutionEmail>,
    contact: Option<PeerResolutionContact>,
}

impl PeerResolutionBuilder {
    pub fn preferred_channel(mut self, value: PeerResolutionPreferredChannel) -> Self {
        self.preferred_channel = Some(value);
        self
    }

    pub fn a2a(mut self, value: PeerResolutionA2A) -> Self {
        self.a2a = Some(value);
        self
    }

    pub fn email(mut self, value: PeerResolutionEmail) -> Self {
        self.email = Some(value);
        self
    }

    pub fn contact(mut self, value: PeerResolutionContact) -> Self {
        self.contact = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`PeerResolution`].
    /// This method will fail if any of the following fields are not set:
    /// - [`preferred_channel`](PeerResolutionBuilder::preferred_channel)
    pub fn build(self) -> Result<PeerResolution, BuildError> {
        Ok(PeerResolution {
            preferred_channel: self
                .preferred_channel
                .ok_or_else(|| BuildError::missing_field("preferred_channel"))?,
            a2a: self.a2a,
            email: self.email,
            contact: self.contact,
        })
    }
}
