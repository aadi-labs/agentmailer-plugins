pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct A2ADirectoryEntry {
    #[serde(default)]
    pub id: String,
    #[serde(default)]
    pub handle: String,
    #[serde(default)]
    pub name: String,
    #[serde(default)]
    pub description: String,
    #[serde(default)]
    pub skills: Vec<HashMap<String, serde_json::Value>>,
    #[serde(rename = "publiclyDiscoverable")]
    #[serde(default)]
    pub publicly_discoverable: bool,
    #[serde(rename = "inboundFilterMode")]
    pub inbound_filter_mode: A2ADirectoryEntryInboundFilterMode,
    #[serde(rename = "verifiedDomain")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub verified_domain: Option<A2ADirectoryEntryVerifiedDomain>,
    #[serde(rename = "cardUrl")]
    #[serde(default)]
    pub card_url: String,
    #[serde(rename = "rpcUrl")]
    #[serde(default)]
    pub rpc_url: String,
    /// Additional properties that are not part of the defined schema.
    #[serde(flatten)]
    pub extra: std::collections::HashMap<String, serde_json::Value>,
}

impl A2ADirectoryEntry {
    pub fn builder() -> A2ADirectoryEntryBuilder {
        <A2ADirectoryEntryBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2ADirectoryEntryBuilder {
    id: Option<String>,
    handle: Option<String>,
    name: Option<String>,
    description: Option<String>,
    skills: Option<Vec<HashMap<String, serde_json::Value>>>,
    publicly_discoverable: Option<bool>,
    inbound_filter_mode: Option<A2ADirectoryEntryInboundFilterMode>,
    verified_domain: Option<A2ADirectoryEntryVerifiedDomain>,
    card_url: Option<String>,
    rpc_url: Option<String>,
}

impl A2ADirectoryEntryBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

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

    pub fn skills(mut self, value: Vec<HashMap<String, serde_json::Value>>) -> Self {
        self.skills = Some(value);
        self
    }

    pub fn publicly_discoverable(mut self, value: bool) -> Self {
        self.publicly_discoverable = Some(value);
        self
    }

    pub fn inbound_filter_mode(mut self, value: A2ADirectoryEntryInboundFilterMode) -> Self {
        self.inbound_filter_mode = Some(value);
        self
    }

    pub fn verified_domain(mut self, value: A2ADirectoryEntryVerifiedDomain) -> Self {
        self.verified_domain = Some(value);
        self
    }

    pub fn card_url(mut self, value: impl Into<String>) -> Self {
        self.card_url = Some(value.into());
        self
    }

    pub fn rpc_url(mut self, value: impl Into<String>) -> Self {
        self.rpc_url = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`A2ADirectoryEntry`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](A2ADirectoryEntryBuilder::id)
    /// - [`handle`](A2ADirectoryEntryBuilder::handle)
    /// - [`name`](A2ADirectoryEntryBuilder::name)
    /// - [`description`](A2ADirectoryEntryBuilder::description)
    /// - [`skills`](A2ADirectoryEntryBuilder::skills)
    /// - [`publicly_discoverable`](A2ADirectoryEntryBuilder::publicly_discoverable)
    /// - [`inbound_filter_mode`](A2ADirectoryEntryBuilder::inbound_filter_mode)
    /// - [`card_url`](A2ADirectoryEntryBuilder::card_url)
    /// - [`rpc_url`](A2ADirectoryEntryBuilder::rpc_url)
    pub fn build(self) -> Result<A2ADirectoryEntry, BuildError> {
        Ok(A2ADirectoryEntry {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            handle: self
                .handle
                .ok_or_else(|| BuildError::missing_field("handle"))?,
            name: self.name.ok_or_else(|| BuildError::missing_field("name"))?,
            description: self
                .description
                .ok_or_else(|| BuildError::missing_field("description"))?,
            skills: self
                .skills
                .ok_or_else(|| BuildError::missing_field("skills"))?,
            publicly_discoverable: self
                .publicly_discoverable
                .ok_or_else(|| BuildError::missing_field("publicly_discoverable"))?,
            inbound_filter_mode: self
                .inbound_filter_mode
                .ok_or_else(|| BuildError::missing_field("inbound_filter_mode"))?,
            verified_domain: self.verified_domain,
            card_url: self
                .card_url
                .ok_or_else(|| BuildError::missing_field("card_url"))?,
            rpc_url: self
                .rpc_url
                .ok_or_else(|| BuildError::missing_field("rpc_url"))?,
            extra: Default::default(),
        })
    }
}
