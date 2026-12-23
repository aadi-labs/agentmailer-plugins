pub use crate::prelude::*;

/// Query parameters for summary
#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct SummaryQueryRequest {
    #[serde(rename = "podId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub pod_id: Option<String>,
    #[serde(rename = "inboxId")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub inbox_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub range: Option<SummaryDeliverabilityRequestRange>,
}

impl SummaryQueryRequest {
    pub fn builder() -> SummaryQueryRequestBuilder {
        <SummaryQueryRequestBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct SummaryQueryRequestBuilder {
    pod_id: Option<String>,
    inbox_id: Option<String>,
    range: Option<SummaryDeliverabilityRequestRange>,
}

impl SummaryQueryRequestBuilder {
    pub fn pod_id(mut self, value: impl Into<String>) -> Self {
        self.pod_id = Some(value.into());
        self
    }

    pub fn inbox_id(mut self, value: impl Into<String>) -> Self {
        self.inbox_id = Some(value.into());
        self
    }

    pub fn range(mut self, value: SummaryDeliverabilityRequestRange) -> Self {
        self.range = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`SummaryQueryRequest`].
    pub fn build(self) -> Result<SummaryQueryRequest, BuildError> {
        Ok(SummaryQueryRequest {
            pod_id: self.pod_id,
            inbox_id: self.inbox_id,
            range: self.range,
        })
    }
}
