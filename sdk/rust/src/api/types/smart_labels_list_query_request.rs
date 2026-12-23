pub use crate::prelude::*;

/// Query parameters for list
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct SmartLabelsListQueryRequest {
    #[serde(rename = "podId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub pod_id: Option<String>,
    #[serde(rename = "inboxId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub inbox_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub enabled: Option<bool>,
}

impl SmartLabelsListQueryRequest {
    pub fn builder() -> SmartLabelsListQueryRequestBuilder {
        <SmartLabelsListQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct SmartLabelsListQueryRequestBuilder {
    pod_id: Option<String>,
    inbox_id: Option<String>,
    enabled: Option<bool>,
}

impl SmartLabelsListQueryRequestBuilder {
    pub fn pod_id(mut self, value: impl Into<String>) -> Self {
        self.pod_id = Some(value.into());
        self
    }

    pub fn inbox_id(mut self, value: impl Into<String>) -> Self {
        self.inbox_id = Some(value.into());
        self
    }

    pub fn enabled(mut self, value: bool) -> Self {
        self.enabled = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`SmartLabelsListQueryRequest`].
    pub fn build(self) -> Result<SmartLabelsListQueryRequest, BuildError> {
        Ok(SmartLabelsListQueryRequest {
            pod_id: self.pod_id,
            inbox_id: self.inbox_id,
            enabled: self.enabled,
        })
    }
}
