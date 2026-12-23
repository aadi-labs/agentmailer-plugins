pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct GetSmartLabelsResponse {
    #[serde(rename = "smartLabel")]
    #[serde(default)]
    pub smart_label: SmartLabel,
}

impl GetSmartLabelsResponse {
    pub fn builder() -> GetSmartLabelsResponseBuilder {
        <GetSmartLabelsResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct GetSmartLabelsResponseBuilder {
    smart_label: Option<SmartLabel>,
}

impl GetSmartLabelsResponseBuilder {
    pub fn smart_label(mut self, value: SmartLabel) -> Self {
        self.smart_label = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`GetSmartLabelsResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`smart_label`](GetSmartLabelsResponseBuilder::smart_label)
    pub fn build(self) -> Result<GetSmartLabelsResponse, BuildError> {
        Ok(GetSmartLabelsResponse {
            smart_label: self
                .smart_label
                .ok_or_else(|| BuildError::missing_field("smart_label"))?,
        })
    }
}
