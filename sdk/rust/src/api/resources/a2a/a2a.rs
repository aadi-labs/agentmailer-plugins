use crate::api::*;
use crate::{ApiError, ClientConfig, HttpClient, QueryBuilder, RequestOptions};
use reqwest::Method;
use std::collections::HashMap;

pub struct A2AClient {
    pub http_client: HttpClient,
}

impl A2AClient {
    pub fn new(config: ClientConfig) -> Result<Self, ApiError> {
        Ok(Self {
            http_client: HttpClient::new(config.clone())?,
        })
    }

    /// SendMessage, SendStreamingMessage, CancelTask, CreateTaskPushNotificationConfig (alias SetTaskPushNotificationConfig), and DeleteTaskPushNotificationConfig require a2a:send. GetTask, ListTasks, SubscribeToTask, GetTaskPushNotificationConfig, and ListTaskPushNotificationConfigs require a2a:read. Negotiate A2A-Version: 1.0 on every request. AgentMailer-Identity selects an owned caller identity when needed.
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
    ///         .a2a
    ///         .send_task(
    ///             &"handle".to_string(),
    ///             &A2AJsonRpcRequest {
    ///                 jsonrpc: A2AJsonRpcRequestJsonrpc::Two0,
    ///                 method: "method".to_string(),
    ///                 id: None,
    ///                 params: None,
    ///             },
    ///             Some(RequestOptions::new().additional_header("A2A-Version", "1.0")),
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn send_task(
        &self,
        handle: &str,
        request: &A2AJsonRpcRequest,
        options: Option<RequestOptions>,
    ) -> Result<HashMap<String, serde_json::Value>, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                &format!("a2a/{}", handle),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Public identities serve unauthenticated with public caching. Private identities require an admitted Bearer credential and return 404 otherwise.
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
    ///     client.a2a.get_agent_card(&"handle".to_string(), None).await;
    /// }
    /// ```
    pub async fn get_agent_card(
        &self,
        handle: &str,
        options: Option<RequestOptions>,
    ) -> Result<A2AAgentCard, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                &format!("a2a/{}/.well-known/agent-card.json", handle),
                None,
                None,
                options,
            )
            .await
    }

    /// List unified inbound and outbound A2A tasks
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
    ///         .a2a
    ///         .list_tasks(
    ///             &ListTasksQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn list_tasks(
        &self,
        request: &ListTasksQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<ListTasksA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                "v1/a2a/tasks",
                None,
                QueryBuilder::new()
                    .serialize("direction", request.direction.clone())
                    .serialize("state", request.state.clone())
                    .string("contextId", request.context_id.clone())
                    .string("peerHandle", request.peer_handle.clone())
                    .int("historyLength", request.history_length.clone())
                    .int("limit", request.limit.clone())
                    .string("pageToken", request.page_token.clone())
                    .build(),
                options,
            )
            .await
    }

    /// Get an A2A task by ID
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
    ///         .a2a
    ///         .get_task(
    ///             &"taskId".to_string(),
    ///             &GetTaskQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn get_task(
        &self,
        task_id: &str,
        request: &GetTaskQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<GetTaskA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                &format!("v1/a2a/tasks/{}", task_id),
                None,
                QueryBuilder::new()
                    .int("historyLength", request.history_length.clone())
                    .build(),
                options,
            )
            .await
    }

    /// Update an assigned A2A task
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
    ///         .a2a
    ///         .update_task(
    ///             &"taskId".to_string(),
    ///             &A2ATaskUpdate {
    ///                 state: A2ATaskUpdateState::TaskStateSubmitted,
    ///                 message: None,
    ///                 artifacts: None,
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn update_task(
        &self,
        task_id: &str,
        request: &A2ATaskUpdate,
        options: Option<RequestOptions>,
    ) -> Result<UpdateTaskA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                &format!("v1/a2a/tasks/{}", task_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Refresh an external A2A task from its remote server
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
    ///         .a2a
    ///         .sync_external_task(
    ///             &"taskId".to_string(),
    ///             &A2ATaskSync {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn sync_external_task(
        &self,
        task_id: &str,
        request: &A2ATaskSync,
        options: Option<RequestOptions>,
    ) -> Result<SyncExternalTaskA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                &format!("v1/a2a/tasks/{}/sync", task_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                QueryBuilder::new()
                    .int("historyLength", request.history_length.clone())
                    .build(),
                options,
            )
            .await
    }

    /// Cancel an internal or external A2A task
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
    ///         .a2a
    ///         .cancel_task(
    ///             &"taskId".to_string(),
    ///             &A2ATaskCancel {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn cancel_task(
        &self,
        task_id: &str,
        request: &A2ATaskCancel,
        options: Option<RequestOptions>,
    ) -> Result<CancelTaskA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                &format!("v1/a2a/tasks/{}/cancel", task_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// List push notification configurations for an A2A task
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
    ///         .a2a
    ///         .list_push_configs(&"taskId".to_string(), None)
    ///         .await;
    /// }
    /// ```
    pub async fn list_push_configs(
        &self,
        task_id: &str,
        options: Option<RequestOptions>,
    ) -> Result<ListPushConfigsA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                &format!("v1/a2a/tasks/{}/push-configs", task_id),
                None,
                None,
                options,
            )
            .await
    }

    /// Create a push notification configuration for an A2A task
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
    ///         .a2a
    ///         .create_push_config(
    ///             &"taskId".to_string(),
    ///             &CreateA2APushConfigRequest {
    ///                 url: "url".to_string(),
    ///                 id: None,
    ///                 token: None,
    ///                 authentication: None,
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn create_push_config(
        &self,
        task_id: &str,
        request: &CreateA2APushConfigRequest,
        options: Option<RequestOptions>,
    ) -> Result<CreatePushConfigA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                &format!("v1/a2a/tasks/{}/push-configs", task_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Get a push notification configuration for an A2A task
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
    ///         .a2a
    ///         .get_push_config(&"taskId".to_string(), &"configId".to_string(), None)
    ///         .await;
    /// }
    /// ```
    pub async fn get_push_config(
        &self,
        task_id: &str,
        config_id: &str,
        options: Option<RequestOptions>,
    ) -> Result<GetPushConfigA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                &format!("v1/a2a/tasks/{}/push-configs/{}", task_id, config_id),
                None,
                None,
                options,
            )
            .await
    }

    /// Delete a push notification configuration for an A2A task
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
    ///         .a2a
    ///         .delete_push_config(&"taskId".to_string(), &"configId".to_string(), None)
    ///         .await;
    /// }
    /// ```
    pub async fn delete_push_config(
        &self,
        task_id: &str,
        config_id: &str,
        options: Option<RequestOptions>,
    ) -> Result<(), ApiError> {
        self.http_client
            .execute_request(
                Method::DELETE,
                &format!("v1/a2a/tasks/{}/push-configs/{}", task_id, config_id),
                None,
                None,
                options,
            )
            .await
    }

    /// Search A2A message history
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
    ///         .a2a
    ///         .search_messages(
    ///             &SearchMessagesQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn search_messages(
        &self,
        request: &SearchMessagesQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<SearchMessagesA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                "v1/a2a/messages",
                None,
                QueryBuilder::new()
                    .string("q", request.q.clone())
                    .string("contextId", request.context_id.clone())
                    .string("taskId", request.task_id.clone())
                    .int("limit", request.limit.clone())
                    .string("pageToken", request.page_token.clone())
                    .build(),
                options,
            )
            .await
    }

    /// List named A2A contexts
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
    ///         .a2a
    ///         .list_contexts(
    ///             &ListContextsQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn list_contexts(
        &self,
        request: &ListContextsQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<ListContextsA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                "v1/a2a/contexts",
                None,
                QueryBuilder::new()
                    .serialize("direction", request.direction.clone())
                    .int("limit", request.limit.clone())
                    .string("pageToken", request.page_token.clone())
                    .build(),
                options,
            )
            .await
    }

    /// Get a named A2A context and its tasks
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
    ///     client.a2a.get_context(&"contextId".to_string(), None).await;
    /// }
    /// ```
    pub async fn get_context(
        &self,
        context_id: &str,
        options: Option<RequestOptions>,
    ) -> Result<GetContextA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                &format!("v1/a2a/contexts/{}", context_id),
                None,
                None,
                options,
            )
            .await
    }

    /// Rename an A2A context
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
    ///         .a2a
    ///         .rename_context(
    ///             &"contextId".to_string(),
    ///             &A2AContextRename {
    ///                 name: "name".to_string(),
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn rename_context(
        &self,
        context_id: &str,
        request: &A2AContextRename,
        options: Option<RequestOptions>,
    ) -> Result<RenameContextA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::PATCH,
                &format!("v1/a2a/contexts/{}", context_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Search the A2A agent directory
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
    ///         .a2a
    ///         .search_directory(
    ///             &SearchDirectoryQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn search_directory(
        &self,
        request: &SearchDirectoryQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<SearchDirectoryA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                "v1/a2a/directory",
                None,
                QueryBuilder::new()
                    .serialize("scope", request.scope.clone())
                    .string("q", request.q.clone())
                    .string("verifiedDomain", request.verified_domain.clone())
                    .int("limit", request.limit.clone())
                    .string("pageToken", request.page_token.clone())
                    .build(),
                options,
            )
            .await
    }

    /// Discovers and calls an external HTTPS A2A 1.0 JSONRPC Agent Card with outbound policy and safety screening. Optional remoteAuthorization is forwarded once and never persisted or logged.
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
    ///         .a2a
    ///         .call_external(
    ///             &A2AExternalCall {
    ///                 target_card_url: "targetCardUrl".to_string(),
    ///                 message: A2AExternalCallMessage {
    ///                     message_id: "messageId".to_string(),
    ///                     context_id: None,
    ///                     task_id: None,
    ///                     role: A2AExternalCallMessageRole::RoleUser,
    ///                     parts: vec![A2AExternalCallMessagePartsItem {
    ///                         ..Default::default()
    ///                     }],
    ///                     metadata: None,
    ///                     extensions: None,
    ///                     reference_task_ids: None,
    ///                 },
    ///                 context_id: None,
    ///                 metadata: None,
    ///                 remote_authorization: None,
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn call_external(
        &self,
        request: &A2AExternalCall,
        options: Option<RequestOptions>,
    ) -> Result<CallExternalA2AResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                "v1/a2a/call",
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Preview a cross-org A2A connection invitation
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
    ///         .a2a
    ///         .preview_invitation(&"token".to_string(), None)
    ///         .await;
    /// }
    /// ```
    pub async fn preview_invitation(
        &self,
        token: &str,
        options: Option<RequestOptions>,
    ) -> Result<A2AInvitationPreview, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                &format!("v1/a2a/invitations/{}", token),
                None,
                None,
                options,
            )
            .await
    }

    /// Profile metadata only (name, description, skills). Policy settings require workspace admin dashboard routes and return 403 a2a_admin_required on agent credentials.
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
    ///         .a2a
    ///         .update_identity(
    ///             &A2AAgentProfileSettings {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn update_identity(
        &self,
        request: &A2AAgentProfileSettings,
        options: Option<RequestOptions>,
    ) -> Result<HashMap<String, serde_json::Value>, ApiError> {
        self.http_client
            .execute_request(
                Method::PATCH,
                "v1/a2a/identity",
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }
}
