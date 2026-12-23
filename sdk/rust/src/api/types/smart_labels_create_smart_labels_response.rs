pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct CreateSmartLabelsResponse {
    #[serde(rename = "smartLabel")]
    #[serde(default)]
    pub smart_label: SmartLabel,
}

impl CreateSmartLabelsResponse {
    pub fn builder() -> CreateSmartLabelsResponseBuilder {
        <CreateSmartLabelsResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct CreateSmartLabelsResponseBuilder {
    smart_label: Option<SmartLabel>,
}

impl CreateSmartLabelsResponseBuilder {
    pub fn smart_label(mut self, value: SmartLabel) -> Self {
        self.smart_label = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`CreateSmartLabelsResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`smart_label`](CreateSmartLabelsResponseBuilder::smart_label)
    pub fn build(self) -> Result<CreateSmartLabelsResponse, BuildError> {
        Ok(CreateSmartLabelsResponse {
            smart_label: self
                .smart_label
                .ok_or_else(|| BuildError::missing_field("smart_label"))?,
        })
    }
}
