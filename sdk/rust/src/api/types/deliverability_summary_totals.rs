pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct DeliverabilitySummaryTotals {
    #[serde(rename = "outboundSent")]
    #[serde(default)]
    pub outbound_sent: i64,
    #[serde(rename = "outboundDelivered")]
    #[serde(default)]
    pub outbound_delivered: i64,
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
    /// Active suppressions (org-wide)
    #[serde(rename = "suppressedCount")]
    #[serde(default)]
    pub suppressed_count: i64,
}

impl DeliverabilitySummaryTotals {
    pub fn builder() -> DeliverabilitySummaryTotalsBuilder {
        <DeliverabilitySummaryTotalsBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct DeliverabilitySummaryTotalsBuilder {
    outbound_sent: Option<i64>,
    outbound_delivered: Option<i64>,
    bounced: Option<i64>,
    hard_bounced: Option<i64>,
    soft_bounced: Option<i64>,
    complained: Option<i64>,
    rejected: Option<i64>,
    suppressed_count: Option<i64>,
}

impl DeliverabilitySummaryTotalsBuilder {
    pub fn outbound_sent(mut self, value: i64) -> Self {
        self.outbound_sent = Some(value);
        self
    }

    pub fn outbound_delivered(mut self, value: i64) -> Self {
        self.outbound_delivered = Some(value);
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

    pub fn suppressed_count(mut self, value: i64) -> Self {
        self.suppressed_count = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`DeliverabilitySummaryTotals`].
    /// This method will fail if any of the following fields are not set:
    /// - [`outbound_sent`](DeliverabilitySummaryTotalsBuilder::outbound_sent)
    /// - [`outbound_delivered`](DeliverabilitySummaryTotalsBuilder::outbound_delivered)
    /// - [`bounced`](DeliverabilitySummaryTotalsBuilder::bounced)
    /// - [`hard_bounced`](DeliverabilitySummaryTotalsBuilder::hard_bounced)
    /// - [`soft_bounced`](DeliverabilitySummaryTotalsBuilder::soft_bounced)
    /// - [`complained`](DeliverabilitySummaryTotalsBuilder::complained)
    /// - [`rejected`](DeliverabilitySummaryTotalsBuilder::rejected)
    /// - [`suppressed_count`](DeliverabilitySummaryTotalsBuilder::suppressed_count)
    pub fn build(self) -> Result<DeliverabilitySummaryTotals, BuildError> {
        Ok(DeliverabilitySummaryTotals {
            outbound_sent: self
                .outbound_sent
                .ok_or_else(|| BuildError::missing_field("outbound_sent"))?,
            outbound_delivered: self
                .outbound_delivered
                .ok_or_else(|| BuildError::missing_field("outbound_delivered"))?,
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
            suppressed_count: self
                .suppressed_count
                .ok_or_else(|| BuildError::missing_field("suppressed_count"))?,
        })
    }
}
