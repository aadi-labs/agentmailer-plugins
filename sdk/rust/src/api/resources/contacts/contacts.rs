use crate::api::*;
use crate::{ApiError, ClientConfig, HttpClient, QueryBuilder, RequestOptions};
use reqwest::Method;

pub struct ContactsClient {
    pub http_client: HttpClient,
}

impl ContactsClient {
    pub fn new(config: ClientConfig) -> Result<Self, ApiError> {
        Ok(Self {
            http_client: HttpClient::new(config.clone())?,
        })
    }

    /// List visible confirmed contacts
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
    ///         .contacts
    ///         .list(
    ///             &ContactsListQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn list(
        &self,
        request: &ContactsListQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<ListContactsResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                "v1/contacts",
                None,
                QueryBuilder::new()
                    .string("q", request.q.clone())
                    .int("limit", request.limit.clone())
                    .string("pageToken", request.page_token.clone())
                    .build(),
                options,
            )
            .await
    }

    /// Create a confirmed contact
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
    ///         .contacts
    ///         .create(
    ///             &ContactCreate {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn create(
        &self,
        request: &ContactCreate,
        options: Option<RequestOptions>,
    ) -> Result<CreateContactsResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                "v1/contacts",
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Reverse-lookup visible contacts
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
    ///         .contacts
    ///         .lookup(
    ///             &LookupQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn lookup(
        &self,
        request: &LookupQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<LookupContactsResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                "v1/contacts/lookup",
                None,
                QueryBuilder::new()
                    .string("email", request.email.clone())
                    .string("emailContains", request.email_contains.clone())
                    .string("emailDomain", request.email_domain.clone())
                    .string("a2aHandle", request.a2a_handle.clone())
                    .string("a2aCardUrl", request.a2a_card_url.clone())
                    .build(),
                options,
            )
            .await
    }

    /// Get a visible confirmed contact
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
    ///     client.contacts.get(&"contactId".to_string(), None).await;
    /// }
    /// ```
    pub async fn get(
        &self,
        contact_id: &str,
        options: Option<RequestOptions>,
    ) -> Result<GetContactsResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                &format!("v1/contacts/{}", contact_id),
                None,
                None,
                options,
            )
            .await
    }

    /// Update a contact profile or channel deltas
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
    ///         .contacts
    ///         .update(
    ///             &"contactId".to_string(),
    ///             &ContactAgentUpdate {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn update(
        &self,
        contact_id: &str,
        request: &ContactAgentUpdate,
        options: Option<RequestOptions>,
    ) -> Result<UpdateContactsResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::PATCH,
                &format!("v1/contacts/{}", contact_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }
}
