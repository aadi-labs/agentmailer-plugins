pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct UpdateSmartLabelsResponse {
    #[serde(rename = "smartLabel")]
    #[serde(default)]
    pub smart_label: SmartLabel,
}

impl UpdateSmartLabelsResponse {
    pub fn builder() -> UpdateSmartLabelsResponseBuilder {
        <UpdateSmartLabelsResponseBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct UpdateSmartLabelsResponseBuilder {
    smart_label: Option<SmartLabel>,
}

impl UpdateSmartLabelsResponseBuilder {
    pub fn smart_label(mut self, value: SmartLabel) -> Self {
        self.smart_label = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`UpdateSmartLabelsResponse`].
    /// This method will fail if any of the following fields are not set:
    /// - [`smart_label`](UpdateSmartLabelsResponseBuilder::smart_label)
    pub fn build(self) -> Result<UpdateSmartLabelsResponse, BuildError> {
        Ok(UpdateSmartLabelsResponse {
            smart_label: self
                .smart_label
                .ok_or_else(|| BuildError::missing_field("smart_label"))?,
        })
    }
}
