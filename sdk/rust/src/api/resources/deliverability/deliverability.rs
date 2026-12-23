use crate::api::*;
use crate::{ApiError, ClientConfig, HttpClient, QueryBuilder, RequestOptions};
use reqwest::Method;

pub struct DeliverabilityClient {
    pub http_client: HttpClient,
}

impl DeliverabilityClient {
    pub fn new(config: ClientConfig) -> Result<Self, ApiError> {
        Ok(Self {
            http_client: HttpClient::new(config.clone())?,
        })
    }

    /// Get outbound deliverability health summary
    ///
    /// # Arguments
    ///
    /// * `options` - Additional request options such as headers, timeout, etc.
    ///
    /// # Returns
    ///
    /// JSON response from the API
    ///
    /// # Examples
    ///
    /// ```no_run
    /// use agentmailer::prelude::*;
    ///
    /// #[tokio::main]
    /// async fn main() {
    ///     let config = ClientConfig {
    ///         token: Some("<token>".to_string()),
    ///         ..Default::default()
    ///     };
    ///     let client = AgentMailer::new(config).expect("Failed to build client");
    ///     client
    ///         .deliverability
    ///         .summary(
    ///             &SummaryQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn summary(
        &self,
        request: &SummaryQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<DeliverabilitySummary, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                "v1/deliverability",
                None,
                QueryBuilder::new()
                    .string("podId", request.pod_id.clone())
                    .string("inboxId", request.inbox_id.clone())
                    .serialize("range", request.range.clone())
                    .build(),
                options,
            )
            .await
    }
}
