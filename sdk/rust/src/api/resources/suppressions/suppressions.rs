use crate::api::*;
use crate::{ApiError, ClientConfig, HttpClient, QueryBuilder, RequestOptions};
use reqwest::Method;

pub struct SuppressionsClient {
    pub http_client: HttpClient,
}

impl SuppressionsClient {
    pub fn new(config: ClientConfig) -> Result<Self, ApiError> {
        Ok(Self {
            http_client: HttpClient::new(config.clone())?,
        })
    }

    /// List organization email suppressions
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
    ///         .suppressions
    ///         .list(
    ///             &SuppressionsListQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn list(
        &self,
        request: &SuppressionsListQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<ListSuppressionsResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                "v1/suppressions",
                None,
                QueryBuilder::new()
                    .serialize("reason", request.reason.clone())
                    .structured_query("query", request.query.clone())
                    .int("limit", request.limit.clone())
                    .string("cursor", request.cursor.clone())
                    .build(),
                options,
            )
            .await
    }

    /// Create or update a manual email suppression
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
    ///         .suppressions
    ///         .create(
    ///             &CreateSuppressionRequest {
    ///                 email: "email".to_string(),
    ///                 reason: None,
    ///                 note: None,
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn create(
        &self,
        request: &CreateSuppressionRequest,
        options: Option<RequestOptions>,
    ) -> Result<CreateSuppressionsResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                "v1/suppressions",
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Delete an email suppression by ID or email address
    ///
    /// # Arguments
    ///
    /// * `target` - Suppression ID (sup_...) or URL-encoded email address
    /// * `options` - Additional request options such as headers, timeout, etc.
    ///
    /// # Returns
    ///
    /// Empty response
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
    ///         .suppressions
    ///         .delete(&"target".to_string(), None)
    ///         .await;
    /// }
    /// ```
    pub async fn delete(
        &self,
        target: &str,
        options: Option<RequestOptions>,
    ) -> Result<(), ApiError> {
        self.http_client
            .execute_request(
                Method::DELETE,
                &format!("v1/suppressions/{}", target),
                None,
                None,
                options,
            )
            .await
    }
}
