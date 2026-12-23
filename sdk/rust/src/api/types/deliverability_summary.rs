pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
pub struct DeliverabilitySummary {
    pub scope: DeliverabilitySummaryScope,
    pub range: DeliverabilitySummaryRange,
    #[serde(rename = "healthStatus")]
    pub health_status: DeliverabilitySummaryHealthStatus,
    #[serde(default)]
    pub rates: DeliverabilitySummaryRates,
    #[serde(default)]
    pub totals: DeliverabilitySummaryTotals,
    #[serde(default)]
    pub domains: Vec<DeliverabilityDomainBreakdown>,
    #[serde(rename = "recentFailures")]
    #[serde(default)]
    pub recent_failures: Vec<DeliverabilityFailureItem>,
}

impl DeliverabilitySummary {
    pub fn builder() -> DeliverabilitySummaryBuilder {
        <DeliverabilitySummaryBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct DeliverabilitySummaryBuilder {
    scope: Option<DeliverabilitySummaryScope>,
    range: Option<DeliverabilitySummaryRange>,
    health_status: Option<DeliverabilitySummaryHealthStatus>,
    rates: Option<DeliverabilitySummaryRates>,
    totals: Option<DeliverabilitySummaryTotals>,
    domains: Option<Vec<DeliverabilityDomainBreakdown>>,
    recent_failures: Option<Vec<DeliverabilityFailureItem>>,
}

impl DeliverabilitySummaryBuilder {
    pub fn scope(mut self, value: DeliverabilitySummaryScope) -> Self {
        self.scope = Some(value);
        self
    }

    pub fn range(mut self, value: DeliverabilitySummaryRange) -> Self {
        self.range = Some(value);
        self
    }

    pub fn health_status(mut self, value: DeliverabilitySummaryHealthStatus) -> Self {
        self.health_status = Some(value);
        self
    }

    pub fn rates(mut self, value: DeliverabilitySummaryRates) -> Self {
        self.rates = Some(value);
        self
    }

    pub fn totals(mut self, value: DeliverabilitySummaryTotals) -> Self {
        self.totals = Some(value);
        self
    }

    pub fn domains(mut self, value: Vec<DeliverabilityDomainBreakdown>) -> Self {
        self.domains = Some(value);
        self
    }

    pub fn recent_failures(mut self, value: Vec<DeliverabilityFailureItem>) -> Self {
        self.recent_failures = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`DeliverabilitySummary`].
    /// This method will fail if any of the following fields are not set:
    /// - [`scope`](DeliverabilitySummaryBuilder::scope)
    /// - [`range`](DeliverabilitySummaryBuilder::range)
    /// - [`health_status`](DeliverabilitySummaryBuilder::health_status)
    /// - [`rates`](DeliverabilitySummaryBuilder::rates)
    /// - [`totals`](DeliverabilitySummaryBuilder::totals)
    /// - [`domains`](DeliverabilitySummaryBuilder::domains)
    /// - [`recent_failures`](DeliverabilitySummaryBuilder::recent_failures)
    pub fn build(self) -> Result<DeliverabilitySummary, BuildError> {
        Ok(DeliverabilitySummary {
            scope: self
                .scope
                .ok_or_else(|| BuildError::missing_field("scope"))?,
            range: self
                .range
                .ok_or_else(|| BuildError::missing_field("range"))?,
            health_status: self
                .health_status
                .ok_or_else(|| BuildError::missing_field("health_status"))?,
            rates: self
                .rates
                .ok_or_else(|| BuildError::missing_field("rates"))?,
            totals: self
                .totals
                .ok_or_else(|| BuildError::missing_field("totals"))?,
            domains: self
                .domains
                .ok_or_else(|| BuildError::missing_field("domains"))?,
            recent_failures: self
                .recent_failures
                .ok_or_else(|| BuildError::missing_field("recent_failures"))?,
        })
    }
}
