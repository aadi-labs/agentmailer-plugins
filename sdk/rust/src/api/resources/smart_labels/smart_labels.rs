use crate::api::*;
use crate::{ApiError, ClientConfig, HttpClient, QueryBuilder, RequestOptions};
use reqwest::Method;

pub struct SmartLabelsClient {
    pub http_client: HttpClient,
}

impl SmartLabelsClient {
    pub fn new(config: ClientConfig) -> Result<Self, ApiError> {
        Ok(Self {
            http_client: HttpClient::new(config.clone())?,
        })
    }

    /// List AI Smart Labels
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
    ///         .smart_labels
    ///         .list(
    ///             &SmartLabelsListQueryRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn list(
        &self,
        request: &SmartLabelsListQueryRequest,
        options: Option<RequestOptions>,
    ) -> Result<ListSmartLabelsResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                "v1/smart-labels",
                None,
                QueryBuilder::new()
                    .string("podId", request.pod_id.clone())
                    .string("inboxId", request.inbox_id.clone())
                    .bool("enabled", request.enabled.clone())
                    .build(),
                options,
            )
            .await
    }

    /// Create an AI Smart Label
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
    ///         .smart_labels
    ///         .create(
    ///             &CreateSmartLabelRequest {
    ///                 name: "name".to_string(),
    ///                 label_name: "labelName".to_string(),
    ///                 prompt: "prompt".to_string(),
    ///                 pod_id: None,
    ///                 inbox_id: None,
    ///                 color: None,
    ///                 min_confidence: None,
    ///                 enabled: None,
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn create(
        &self,
        request: &CreateSmartLabelRequest,
        options: Option<RequestOptions>,
    ) -> Result<CreateSmartLabelsResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                "v1/smart-labels",
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Requires both labels:read and messages:read. Evaluates a draft Smart Label prompt against recent inbound messages without modifying labels.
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
    ///         .smart_labels
    ///         .preview(
    ///             &PreviewSmartLabelRequest {
    ///                 prompt: "prompt".to_string(),
    ///                 min_confidence: None,
    ///                 pod_id: None,
    ///                 inbox_id: None,
    ///                 limit: None,
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn preview(
        &self,
        request: &PreviewSmartLabelRequest,
        options: Option<RequestOptions>,
    ) -> Result<PreviewSmartLabelResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::POST,
                "v1/smart-labels/preview",
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }

    /// Get an AI Smart Label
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
    ///         .smart_labels
    ///         .get(&"smartLabelId".to_string(), None)
    ///         .await;
    /// }
    /// ```
    pub async fn get(
        &self,
        smart_label_id: &str,
        options: Option<RequestOptions>,
    ) -> Result<GetSmartLabelsResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::GET,
                &format!("v1/smart-labels/{}", smart_label_id),
                None,
                None,
                options,
            )
            .await
    }

    /// Delete an AI Smart Label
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
    ///         .smart_labels
    ///         .delete(&"smartLabelId".to_string(), None)
    ///         .await;
    /// }
    /// ```
    pub async fn delete(
        &self,
        smart_label_id: &str,
        options: Option<RequestOptions>,
    ) -> Result<(), ApiError> {
        self.http_client
            .execute_request(
                Method::DELETE,
                &format!("v1/smart-labels/{}", smart_label_id),
                None,
                None,
                options,
            )
            .await
    }

    /// Update an AI Smart Label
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
    ///         .smart_labels
    ///         .update(
    ///             &"smartLabelId".to_string(),
    ///             &UpdateSmartLabelRequest {
    ///                 ..Default::default()
    ///             },
    ///             None,
    ///         )
    ///         .await;
    /// }
    /// ```
    pub async fn update(
        &self,
        smart_label_id: &str,
        request: &UpdateSmartLabelRequest,
        options: Option<RequestOptions>,
    ) -> Result<UpdateSmartLabelsResponse, ApiError> {
        self.http_client
            .execute_request(
                Method::PATCH,
                &format!("v1/smart-labels/{}", smart_label_id),
                Some(serde_json::to_value(request).map_err(ApiError::Serialization)?),
                None,
                options,
            )
            .await
    }
}
