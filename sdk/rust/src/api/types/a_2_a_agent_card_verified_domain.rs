pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct A2AAgentCardVerifiedDomain {
    #[serde(default)]
    pub domain: String,
    #[serde(default)]
    pub verified: bool,
}

impl A2AAgentCardVerifiedDomain {
    pub fn builder() -> A2AAgentCardVerifiedDomainBuilder {
        <A2AAgentCardVerifiedDomainBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2AAgentCardVerifiedDomainBuilder {
    domain: Option<String>,
    verified: Option<bool>,
}

impl A2AAgentCardVerifiedDomainBuilder {
    pub fn domain(mut self, value: impl Into<String>) -> Self {
        self.domain = Some(value.into());
        self
    }

    pub fn verified(mut self, value: bool) -> Self {
        self.verified = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2AAgentCardVerifiedDomain`].
    /// This method will fail if any of the following fields are not set:
    /// - [`domain`](A2AAgentCardVerifiedDomainBuilder::domain)
    /// - [`verified`](A2AAgentCardVerifiedDomainBuilder::verified)
    pub fn build(self) -> Result<A2AAgentCardVerifiedDomain, BuildError> {
        Ok(A2AAgentCardVerifiedDomain {
            domain: self
                .domain
                .ok_or_else(|| BuildError::missing_field("domain"))?,
            verified: self
                .verified
                .ok_or_else(|| BuildError::missing_field("verified"))?,
        })
    }
}
