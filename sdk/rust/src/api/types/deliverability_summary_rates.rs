pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct DeliverabilitySummaryRates {
    #[serde(rename = "deliveryRate")]
    #[serde(default)]
    #[serde(with = "crate::core::number_serializers")]
    pub delivery_rate: f64,
    #[serde(rename = "bounceRate")]
    #[serde(default)]
    #[serde(with = "crate::core::number_serializers")]
    pub bounce_rate: f64,
    #[serde(rename = "complaintRate")]
    #[serde(default)]
    #[serde(with = "crate::core::number_serializers")]
    pub complaint_rate: f64,
}

impl DeliverabilitySummaryRates {
    pub fn builder() -> DeliverabilitySummaryRatesBuilder {
        <DeliverabilitySummaryRatesBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct DeliverabilitySummaryRatesBuilder {
    delivery_rate: Option<f64>,
    bounce_rate: Option<f64>,
    complaint_rate: Option<f64>,
}

impl DeliverabilitySummaryRatesBuilder {
    pub fn delivery_rate(mut self, value: f64) -> Self {
        self.delivery_rate = Some(value);
        self
    }

    pub fn bounce_rate(mut self, value: f64) -> Self {
        self.bounce_rate = Some(value);
        self
    }

    pub fn complaint_rate(mut self, value: f64) -> Self {
        self.complaint_rate = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`DeliverabilitySummaryRates`].
    /// This method will fail if any of the following fields are not set:
    /// - [`delivery_rate`](DeliverabilitySummaryRatesBuilder::delivery_rate)
    /// - [`bounce_rate`](DeliverabilitySummaryRatesBuilder::bounce_rate)
    /// - [`complaint_rate`](DeliverabilitySummaryRatesBuilder::complaint_rate)
    pub fn build(self) -> Result<DeliverabilitySummaryRates, BuildError> {
        Ok(DeliverabilitySummaryRates {
            delivery_rate: self
                .delivery_rate
                .ok_or_else(|| BuildError::missing_field("delivery_rate"))?,
            bounce_rate: self
                .bounce_rate
                .ok_or_else(|| BuildError::missing_field("bounce_rate"))?,
            complaint_rate: self
                .complaint_rate
                .ok_or_else(|| BuildError::missing_field("complaint_rate"))?,
        })
    }
}
