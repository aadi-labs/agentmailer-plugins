use crate::api::*;
use crate::{ApiError, ClientConfig, HttpClient, QueryBuilder, RequestOptions};
use reqwest::Method;

pub struct MessagesClient {
    pub http_client: HttpClient,
}

impl MessagesClient {
    pub fn new(config: ClientConfig) -> Result<Self, ApiError> {
        Ok(Self {
            http_client: HttpClient::new(config.clone())?,
        })
    }

    /// List or search messages
    ///
    /// # Arguments
    ///
    /// * `unread_only` - Alias: unreadOnly
    /// * `starred_only` - Alias: starredOnly
    /// * `include_archived` - Alias: includeArchived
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
    ///         .messages
    ///         .list(
    ///             &"inboxId".to_string(),
    ///             &MessagesListQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn list(
        &self,
        inbox_id: &str,
        request: &MessagesListQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<ListMessagesResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                &format!("v1/inboxes/{}/messages", inbox_id),
                None,
                QueryBuilder::new()
                    .int("limit", request.limit.clone())
                    .string("page_token", request.page_token.clone())
                    .string("thread_id", request.thread_id.clone())
                    .string("label", request.label.clone())
                    .structured_query("query", request.query.clone())
                    .datetime("before", request.before.clone())
                    .datetime("after", request.after.clone())
                    .serialize("direction", request.direction.clone())
                    .bool("unread_only", request.unread_only.clone())
                    .bool("starred_only", request.starred_only.clone())
                    .bool("include_archived", request.include_archived.clone())
                    .build(),
                options,
            )
            .await
    }

    /// Send a message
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
    ///         .messages
    ///         .send(
    ///             &"inboxId".to_string(),
    ///             &MessageCompose {
    ///                 to: vec![MessageComposeToItem::String("to".to_string())],
    ///                 ..Default::default()
    ///             },
    ///             Some(RequestOptions::new().additional_header("Idempotency-Key", "Idempotency-Key")),
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn send(
        &self,
        inbox_id: &str,
        request: &MessageCompose,
        options: Option<RequestOptions>,
    ) -> Result<SendMessagesResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                &format!("v1/inboxes/{}/messages/send", inbox_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Get a message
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
    ///         .messages
    ///         .get(&"inboxId".to_string(), &"messageId".to_string(), None)
    ///         .await;
    /// }
    /// ```
    pub async fn get(
        &self,
        inbox_id: &str,
        message_id: &str,
        options: Option<RequestOptions>,
    ) -> Result<GetMessagesResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                &format!("v1/inboxes/{}/messages/{}", inbox_id, message_id),
                None,
                None,
                options,
            )
            .await
    }

    /// Delete a message
    ///
    /// # Arguments
    ///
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
    ///         .messages
    ///         .delete(&"inboxId".to_string(), &"messageId".to_string(), None)
    ///         .await;
    /// }
    /// ```
    pub async fn delete(
        &self,
        inbox_id: &str,
        message_id: &str,
        options: Option<RequestOptions>,
    ) -> Result<(), ApiError> {
        self.http_client
            .execute_request(
                Method::DELETE,
                &format!("v1/inboxes/{}/messages/{}", inbox_id, message_id),
                None,
                None,
                options,
            )
            .await
    }

    /// Update message read, star, or archive state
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
    ///         .messages
    ///         .update_state(
    ///             &"inboxId".to_string(),
    ///             &"messageId".to_string(),
    ///             &MessageStateUpdate {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn update_state(
        &self,
        inbox_id: &str,
        message_id: &str,
        request: &MessageStateUpdate,
        options: Option<RequestOptions>,
    ) -> Result<UpdateStateMessagesResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::PATCH,
                &format!("v1/inboxes/{}/messages/{}", inbox_id, message_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Reply to a message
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
    ///         .messages
    ///         .reply(
    ///             &"inboxId".to_string(),
    ///             &"messageId".to_string(),
    ///             &ReplyCompose {
    ///                 ..Default::default()
    ///             },
    ///             Some(RequestOptions::new().additional_header("Idempotency-Key", "Idempotency-Key")),
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn reply(
        &self,
        inbox_id: &str,
        message_id: &str,
        request: &ReplyCompose,
        options: Option<RequestOptions>,
    ) -> Result<ReplyMessagesResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                &format!("v1/inboxes/{}/messages/{}/reply", inbox_id, message_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Reply all to a message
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
    ///         .messages
    ///         .reply_all(
    ///             &"inboxId".to_string(),
    ///             &"messageId".to_string(),
    ///             &ReplyCompose {
    ///                 ..Default::default()
    ///             },
    ///             Some(RequestOptions::new().additional_header("Idempotency-Key", "Idempotency-Key")),
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn reply_all(
        &self,
        inbox_id: &str,
        message_id: &str,
        request: &ReplyCompose,
        options: Option<RequestOptions>,
    ) -> Result<ReplyAllMessagesResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                &format!("v1/inboxes/{}/messages/{}/reply-all", inbox_id, message_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Forward a message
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
    ///         .messages
    ///         .forward(
    ///             &"inboxId".to_string(),
    ///             &"messageId".to_string(),
    ///             &MessageCompose {
    ///                 to: vec![MessageComposeToItem::String("to".to_string())],
    ///                 ..Default::default()
    ///             },
    ///             Some(RequestOptions::new().additional_header("Idempotency-Key", "Idempotency-Key")),
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn forward(
        &self,
        inbox_id: &str,
        message_id: &str,
        request: &MessageCompose,
        options: Option<RequestOptions>,
    ) -> Result<ForwardMessagesResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                &format!("v1/inboxes/{}/messages/{}/forward", inbox_id, message_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }
}
