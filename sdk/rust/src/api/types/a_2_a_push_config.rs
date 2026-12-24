pub use crate::prelude::*;

#[derive(Debug, Clone, Serialize, Deserialize, Default, PartialEq, Eq, Hash)]
pub struct A2APushConfig {
    #[serde(default)]
    pub id: String,
    #[serde(rename = "taskId")]
    #[serde(default)]
    pub task_id: String,
    #[serde(default)]
    pub url: String,
    #[serde(rename = "hasToken")]
    #[serde(default)]
    pub has_token: bool,
    #[serde(rename = "authSchemes")]
    #[serde(default)]
    pub auth_schemes: Vec<A2APushConfigAuthSchemesItem>,
    #[serde(default)]
    pub enabled: bool,
    #[serde(rename = "consecutiveFailures")]
    #[serde(default)]
    pub consecutive_failures: i64,
    #[serde(rename = "lastStatusCode")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub last_status_code: Option<i64>,
    #[serde(rename = "lastError")]
    #[serde(skip_serializing_if = "Option::is_none")]
    pub last_error: Option<String>,
    #[serde(rename = "lastDeliveredAt")]
    #[serde(skip_serializing_if = "Option::is_none")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset::option")]
    pub last_delivered_at: Option<DateTime<FixedOffset>>,
    #[serde(rename = "createdAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub created_at: DateTime<FixedOffset>,
    #[serde(rename = "updatedAt")]
    #[serde(default)]
    #[serde(with = "crate::core::flexible_datetime::offset")]
    pub updated_at: DateTime<FixedOffset>,
}

impl A2APushConfig {
    pub fn builder() -> A2APushConfigBuilder {
        <A2APushConfigBuilder as Default>::default()
    }
}

#[derive(Clone, PartialEq, Default, Debug)]
#[non_exhaustive]
pub struct A2APushConfigBuilder {
    id: Option<String>,
    task_id: Option<String>,
    url: Option<String>,
    has_token: Option<bool>,
    auth_schemes: Option<Vec<A2APushConfigAuthSchemesItem>>,
    enabled: Option<bool>,
    consecutive_failures: Option<i64>,
    last_status_code: Option<i64>,
    last_error: Option<String>,
    last_delivered_at: Option<DateTime<FixedOffset>>,
    created_at: Option<DateTime<FixedOffset>>,
    updated_at: Option<DateTime<FixedOffset>>,
}

impl A2APushConfigBuilder {
    pub fn id(mut self, value: impl Into<String>) -> Self {
        self.id = Some(value.into());
        self
    }

    pub fn task_id(mut self, value: impl Into<String>) -> Self {
        self.task_id = Some(value.into());
        self
    }

    pub fn url(mut self, value: impl Into<String>) -> Self {
        self.url = Some(value.into());
        self
    }

    pub fn has_token(mut self, value: bool) -> Self {
        self.has_token = Some(value);
        self
    }

    pub fn auth_schemes(mut self, value: Vec<A2APushConfigAuthSchemesItem>) -> Self {
        self.auth_schemes = Some(value);
        self
    }

    pub fn enabled(mut self, value: bool) -> Self {
        self.enabled = Some(value);
        self
    }

    pub fn consecutive_failures(mut self, value: i64) -> Self {
        self.consecutive_failures = Some(value);
        self
    }

    pub fn last_status_code(mut self, value: i64) -> Self {
        self.last_status_code = Some(value);
        self
    }

    pub fn last_error(mut self, value: impl Into<String>) -> Self {
        self.last_error = Some(value.into());
        self
    }

    pub fn last_delivered_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.last_delivered_at = Some(value);
        self
    }

    pub fn created_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.created_at = Some(value);
        self
    }

    pub fn updated_at(mut self, value: DateTime<FixedOffset>) -> Self {
        self.updated_at = Some(value);
        self
    }

    /// Consumes the builder and constructs a [`A2APushConfig`].
    /// This method will fail if any of the following fields are not set:
    /// - [`id`](A2APushConfigBuilder::id)
    /// - [`task_id`](A2APushConfigBuilder::task_id)
    /// - [`url`](A2APushConfigBuilder::url)
    /// - [`has_token`](A2APushConfigBuilder::has_token)
    /// - [`auth_schemes`](A2APushConfigBuilder::auth_schemes)
    /// - [`enabled`](A2APushConfigBuilder::enabled)
    /// - [`consecutive_failures`](A2APushConfigBuilder::consecutive_failures)
    /// - [`created_at`](A2APushConfigBuilder::created_at)
    /// - [`updated_at`](A2APushConfigBuilder::updated_at)
    pub fn build(self) -> Result<A2APushConfig, BuildError> {
        Ok(A2APushConfig {
            id: self.id.ok_or_else(|| BuildError::missing_field("id"))?,
            task_id: self
                .task_id
                .ok_or_else(|| BuildError::missing_field("task_id"))?,
            url: self.url.ok_or_else(|| BuildError::missing_field("url"))?,
            has_token: self
                .has_token
                .ok_or_else(|| BuildError::missing_field("has_token"))?,
            auth_schemes: self
                .auth_schemes
                .ok_or_else(|| BuildError::missing_field("auth_schemes"))?,
            enabled: self
                .enabled
                .ok_or_else(|| BuildError::missing_field("enabled"))?,
            consecutive_failures: self
                .consecutive_failures
                .ok_or_else(|| BuildError::missing_field("consecutive_failures"))?,
            last_status_code: self.last_status_code,
            last_error: self.last_error,
            last_delivered_at: self.last_delivered_at,
            created_at: self
                .created_at
                .ok_or_else(|| BuildError::missing_field("created_at"))?,
            updated_at: self
                .updated_at
                .ok_or_else(|| BuildError::missing_field("updated_at"))?,
        })
    }
}
