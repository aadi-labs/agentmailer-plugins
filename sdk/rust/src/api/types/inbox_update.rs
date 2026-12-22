pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct InboxUpdate {
    #[serde(rename = "displayName")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub display_name: Option<String>,
    #[serde(rename = "clientId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub client_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub metadata: Option<HashMap<String, Option<InboxUpdateMetadataValue>>>,
    #[serde(rename = "signatureEnabled")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub signature_enabled: Option<bool>,
    #[serde(rename = "signatureText")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub signature_text: Option<String>,
    #[serde(rename = "signatureHtml")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub signature_html: Option<String>,
}

impl InboxUpdate {
    pub fn builder() -> InboxUpdateBuilder {
        <InboxUpdateBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct InboxUpdateBuilder {
    display_name: Option<String>,
    client_id: Option<String>,
    metadata: Option<HashMap<String, Option<InboxUpdateMetadataValue>>>,
    signature_enabled: Option<bool>,
    signature_text: Option<String>,
    signature_html: Option<String>,
}

impl InboxUpdateBuilder {
    pub fn display_name(mut self, value: impl Into<String>) -> Self {
        self.display_name = Some(value.into());
        self
    }

    pub fn client_id(mut self, value: impl Into<String>) -> Self {
        self.client_id = Some(value.into());
        self
    }

    pub fn metadata(mut self, value: HashMap<String, Option<InboxUpdateMetadataValue>>) -> Self {
        self.metadata = Some(value);
        self
    }

    pub fn signature_enabled(mut self, value: bool) -> Self {
        self.signature_enabled = Some(value);
        self
    }

    pub fn signature_text(mut self, value: impl Into<String>) -> Self {
        self.signature_text = Some(value.into());
        self
    }

    pub fn signature_html(mut self, value: impl Into<String>) -> Self {
        self.signature_html = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`InboxUpdate`].
    pub fn build(self) -> Result<InboxUpdate, BuildError> {
        Ok(InboxUpdate {
            display_name: self.display_name,
            client_id: self.client_id,
            metadata: self.metadata,
            signature_enabled: self.signature_enabled,
            signature_text: self.signature_text,
            signature_html: self.signature_html,
        })
    }
}
