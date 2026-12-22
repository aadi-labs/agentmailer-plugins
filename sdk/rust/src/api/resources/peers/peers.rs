use crate::api::*;
use crate::{ApiError, ClientConfig, HttpClient, QueryBuilder, RequestOptions};
use reqwest::Method;

pub struct PeersClient {
    pub http_client: HttpClient,
}

impl PeersClient {
    pub fn new(config: ClientConfig) -> Result<Self, ApiError> {
        Ok(Self {
            http_client: HttpClient::new(config.clone())?,
        })
    }

    /// Requires a2a:read or messages:read. Resolving by contactId additionally requires contacts:read.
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
    ///         .peers
    ///         .resolve(
    ///             &ResolveQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn resolve(
        &self,
        request: &ResolveQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<PeerResolution, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                "v1/peers/resolve",
                None,
                QueryBuilder::new()
                    .string("email", request.email.clone())
                    .string("handle", request.handle.clone())
                    .string("contactId", request.contact_id.clone())
                    .string("inboxId", request.inbox_id.clone())
                    .build(),
                options,
            )
            .await
    }
}
