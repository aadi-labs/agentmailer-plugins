pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq)]
pub struct DeliverabilityDomainBreakdown {
    #[serde(default)]
    pub domain: String,
    #[serde(rename = "totalEvents")]
    #[serde(default)]
    pub total_events: i64,
    #[serde(default)]
    pub delivered: i64,
    #[serde(default)]
    pub bounced: i64,
    #[serde(rename = "hardBounced")]
    #[serde(default)]
    pub hard_bounced: i64,
    #[serde(rename = "softBounced")]
    #[serde(default)]
    pub soft_bounced: i64,
    #[serde(default)]
    pub complained: i64,
    #[serde(default)]
    pub rejected: i64,
    #[serde(rename = "deliveryRate")]
    #[serde(default)]
    #[serde(with = "crate::core::number_serializers")]
    pub delivery_rate: f64,
    #[serde(rename = "bounceRate")]
    #[serde(default)]
    #[serde(with = "crate::core::number_serializers")]
    pub bounce_rate: f64,
    #[serde(rename = "topDiagnosticCode")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub top_diagnostic_code: Option<String>,
}

impl DeliverabilityDomainBreakdown {
    pub fn builder() -> DeliverabilityDomainBreakdownBuilder {
        <DeliverabilityDomainBreakdownBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct DeliverabilityDomainBreakdownBuilder {
    domain: Option<String>,
    total_events: Option<i64>,
    delivered: Option<i64>,
    bounced: Option<i64>,
    hard_bounced: Option<i64>,
    soft_bounced: Option<i64>,
    complained: Option<i64>,
    rejected: Option<i64>,
    delivery_rate: Option<f64>,
    bounce_rate: Option<f64>,
    top_diagnostic_code: Option<String>,
}

impl DeliverabilityDomainBreakdownBuilder {
    pub fn domain(mut self, value: impl Into<String>) -> Self {
        self.domain = Some(value.into());
        self
    }

    pub fn total_events(mut self, value: i64) -> Self {
        self.total_events = Some(value);
        self
    }

    pub fn delivered(mut self, value: i64) -> Self {
        self.delivered = Some(value);
        self
    }

    pub fn bounced(mut self, value: i64) -> Self {
        self.bounced = Some(value);
        self
    }

    pub fn hard_bounced(mut self, value: i64) -> Self {
        self.hard_bounced = Some(value);
        self
    }

    pub fn soft_bounced(mut self, value: i64) -> Self {
        self.soft_bounced = Some(value);
        self
    }

    pub fn complained(mut self, value: i64) -> Self {
        self.complained = Some(value);
        self
    }

    pub fn rejected(mut self, value: i64) -> Self {
        self.rejected = Some(value);
        self
    }

    pub fn delivery_rate(mut self, value: f64) -> Self {
        self.delivery_rate = Some(value);
        self
    }

    pub fn bounce_rate(mut self, value: f64) -> Self {
        self.bounce_rate = Some(value);
        self
    }

    pub fn top_diagnostic_code(mut self, value: impl Into<String>) -> Self {
        self.top_diagnostic_code = Some(value.into());
        self
    }

    /// Consumes the builder and constructs a [`DeliverabilityDomainBreakdown`].
    /// This method will fail if any of the following fields are not set:
    /// - [`domain`](DeliverabilityDomainBreakdownBuilder::domain)
    /// - [`total_events`](DeliverabilityDomainBreakdownBuilder::total_events)
    /// - [`delivered`](DeliverabilityDomainBreakdownBuilder::delivered)
    /// - [`bounced`](DeliverabilityDomainBreakdownBuilder::bounced)
    /// - [`hard_bounced`](DeliverabilityDomainBreakdownBuilder::hard_bounced)
    /// - [`soft_bounced`](DeliverabilityDomainBreakdownBuilder::soft_bounced)
    /// - [`complained`](DeliverabilityDomainBreakdownBuilder::complained)
    /// - [`rejected`](DeliverabilityDomainBreakdownBuilder::rejected)
    /// - [`delivery_rate`](DeliverabilityDomainBreakdownBuilder::delivery_rate)
    /// - [`bounce_rate`](DeliverabilityDomainBreakdownBuilder::bounce_rate)
    pub fn build(self) -> Result<DeliverabilityDomainBreakdown, BuildError> {
        Ok(DeliverabilityDomainBreakdown {
            domain: self
                .domain
                .ok_or_else(|| BuildError::missing_field("domain"))?,
            total_events: self
                .total_events
                .ok_or_else(|| BuildError::missing_field("total_events"))?,
            delivered: self
                .delivered
                .ok_or_else(|| BuildError::missing_field("delivered"))?,
            bounced: self
                .bounced
                .ok_or_else(|| BuildError::missing_field("bounced"))?,
            hard_bounced: self
                .hard_bounced
                .ok_or_else(|| BuildError::missing_field("hard_bounced"))?,
            soft_bounced: self
                .soft_bounced
                .ok_or_else(|| BuildError::missing_field("soft_bounced"))?,
            complained: self
                .complained
                .ok_or_else(|| BuildError::missing_field("complained"))?,
            rejected: self
                .rejected
                .ok_or_else(|| BuildError::missing_field("rejected"))?,
            delivery_rate: self
                .delivery_rate
                .ok_or_else(|| BuildError::missing_field("delivery_rate"))?,
            bounce_rate: self
                .bounce_rate
                .ok_or_else(|| BuildError::missing_field("bounce_rate"))?,
            top_diagnostic_code: self.top_diagnostic_code,
        })
    }
}
