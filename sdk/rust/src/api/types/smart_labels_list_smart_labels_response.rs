pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct ListSmartLabelsResponse {
    #[serde(rename = "smartLabels")]
    #[serde(default)]
    pub smart_labels: Vec<SmartLabel>,
}

impl ListSmartLabelsResponse {
    pub fn builder() -> ListSmartLabelsResponseBuilder {
        <ListSmartLabelsResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct ListSmartLabelsResponseBuilder {
    smart_labels: Option<Vec<SmartLabel>>,
}

impl ListSmartLabelsResponseBuilder {
    pub fn smart_labels(mut self, value: Vec<SmartLabel>) -> Self {
        self.smart_labels = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`ListSmartLabelsResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`smart_labels`](ListSmartLabelsResponseBuilder::smart_labels)
    pub fn build(self) -> Result<ListSmartLabelsResponse, BuildError> {
        Ok(ListSmartLabelsResponse {
            smart_labels: self
                .smart_labels
                .ok_or_else(|| BuildError::missing_field("smart_labels"))?,
        })
    }
}
