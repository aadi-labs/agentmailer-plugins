pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct A2ADirectoryEntryVerifiedDomain {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub domain: Option<String>,
}

impl A2ADirectoryEntryVerifiedDomain {
    pub fn builder() -> A2ADirectoryEntryVerifiedDomainBuilder {
        <A2ADirectoryEntryVerifiedDomainBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2ADirectoryEntryVerifiedDomainBuilder {
    id: Option<String>,
    domain: Option<String>,
}

impl A2ADirectoryEntryVerifiedDomainBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn domain(mut self, value: impl Into<String>) -> Self {
        self.domain = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`A2ADirectoryEntryVerifiedDomain`].
    pub fn build(self) -> Result<A2ADirectoryEntryVerifiedDomain, BuildError> {
        Ok(A2ADirectoryEntryVerifiedDomain {
            id: self.id,
            domain: self.domain,
        })
    }
}
