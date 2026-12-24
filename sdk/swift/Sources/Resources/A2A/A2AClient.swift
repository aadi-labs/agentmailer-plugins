import Foundation

public final class A2AClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// SendMessage, SendStreamingMessage, CancelTask, CreateTaskPushNotificationConfig (alias SetTaskPushNotificationConfig), and DeleteTaskPushNotificationConfig require a2a:send. GetTask, ListTasks, SubscribeToTask, GetTaskPushNotificationConfig, and ListTaskPushNotificationConfigs require a2a:read. Negotiate A2A-Version: 1.0 on every request. AgentMailer-Identity selects an owned caller identity when needed.
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.sendTask(
    ///         handle: "handle",
    ///         request: .init(
    ///             jsonrpc: .two0,
    ///             id: .null,
    ///             method: "method"
    ///         )
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func sendTask(handle: String, agentMailerIdentity: String? = nil, request: Requests.A2AJsonRpcRequest, requestOptions: RequestOptions? = nil) async throws -> [String: JSONValue] {
        return try await httpClient.performRequest(
            method: .post,
            path: "/a2a/\(handle)",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: [String: JSONValue].self
        )
    }

    /// Public identities serve unauthenticated with public caching. Private identities require an admitted Bearer credential and return 404 otherwise.
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.getAgentCard(handle: "handle")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getAgentCard(handle: String, agentMailerIdentity: String? = nil, requestOptions: RequestOptions? = nil) async throws -> A2AAgentCard {
        return try await httpClient.performRequest(
            method: .get,
            path: "/a2a/\(handle)/.well-known/agent-card.json",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            requestOptions: requestOptions,
            responseType: A2AAgentCard.self
        )
    }

    /// List unified inbound and outbound A2A tasks
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.listTasks()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listTasks(agentMailerIdentity: String? = nil, direction: ListTasksA2ARequestDirection? = nil, state: ListTasksA2ARequestState? = nil, contextId: String? = nil, peerHandle: String? = nil, historyLength: Int? = nil, limit: Int? = nil, pageToken: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListTasksA2AResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/a2a/tasks",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            queryParams: [
                "direction": direction.map { .string($0.rawValue) }, 
                "state": state.map { .string($0.rawValue) }, 
                "contextId": contextId.map { .string($0) }, 
                "peerHandle": peerHandle.map { .string($0) }, 
                "historyLength": historyLength.map { .int($0) }, 
                "limit": limit.map { .int($0) }, 
                "pageToken": pageToken.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListTasksA2AResponse.self
        )
    }

    /// Get an A2A task by ID
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.getTask(taskId: "taskId")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getTask(taskId: String, agentMailerIdentity: String? = nil, historyLength: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> GetTaskA2AResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/a2a/tasks/\(taskId)",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            queryParams: [
                "historyLength": historyLength.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: GetTaskA2AResponse.self
        )
    }

    /// Update an assigned A2A task
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.updateTask(
    ///         taskId: "taskId",
    ///         request: .init(state: .taskStateSubmitted)
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateTask(taskId: String, agentMailerIdentity: String? = nil, request: Requests.A2ATaskUpdate, requestOptions: RequestOptions? = nil) async throws -> UpdateTaskA2AResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/a2a/tasks/\(taskId)",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: UpdateTaskA2AResponse.self
        )
    }

    /// Refresh an external A2A task from its remote server
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.syncExternalTask(
    ///         taskId: "taskId",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func syncExternalTask(taskId: String, agentMailerIdentity: String? = nil, historyLength: Int? = nil, request: Requests.A2ATaskSync, requestOptions: RequestOptions? = nil) async throws -> SyncExternalTaskA2AResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/a2a/tasks/\(taskId)/sync",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            queryParams: [
                "historyLength": historyLength.map { .int($0) }
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: SyncExternalTaskA2AResponse.self
        )
    }

    /// Cancel an internal or external A2A task
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.cancelTask(
    ///         taskId: "taskId",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func cancelTask(taskId: String, agentMailerIdentity: String? = nil, request: Requests.A2ATaskCancel, requestOptions: RequestOptions? = nil) async throws -> CancelTaskA2AResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/a2a/tasks/\(taskId)/cancel",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: CancelTaskA2AResponse.self
        )
    }

    /// List push notification configurations for an A2A task
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.listPushConfigs(taskId: "taskId")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listPushConfigs(taskId: String, agentMailerIdentity: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListPushConfigsA2AResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/a2a/tasks/\(taskId)/push-configs",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            requestOptions: requestOptions,
            responseType: ListPushConfigsA2AResponse.self
        )
    }

    /// Create a push notification configuration for an A2A task
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.createPushConfig(
    ///         taskId: "taskId",
    ///         request: .init(url: "url")
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createPushConfig(taskId: String, agentMailerIdentity: String? = nil, request: Requests.CreateA2APushConfigRequest, requestOptions: RequestOptions? = nil) async throws -> CreatePushConfigA2AResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/a2a/tasks/\(taskId)/push-configs",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: CreatePushConfigA2AResponse.self
        )
    }

    /// Get a push notification configuration for an A2A task
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.getPushConfig(
    ///         taskId: "taskId",
    ///         configId: "configId"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getPushConfig(taskId: String, configId: String, agentMailerIdentity: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetPushConfigA2AResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/a2a/tasks/\(taskId)/push-configs/\(configId)",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            requestOptions: requestOptions,
            responseType: GetPushConfigA2AResponse.self
        )
    }

    /// Delete a push notification configuration for an A2A task
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.deletePushConfig(
    ///         taskId: "taskId",
    ///         configId: "configId"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deletePushConfig(taskId: String, configId: String, agentMailerIdentity: String? = nil, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/a2a/tasks/\(taskId)/push-configs/\(configId)",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            requestOptions: requestOptions
        )
    }

    /// Search A2A message history
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.searchMessages()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchMessages(agentMailerIdentity: String? = nil, q: String? = nil, contextId: String? = nil, taskId: String? = nil, limit: Int? = nil, pageToken: String? = nil, requestOptions: RequestOptions? = nil) async throws -> SearchMessagesA2AResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/a2a/messages",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            queryParams: [
                "q": q.map { .string($0) }, 
                "contextId": contextId.map { .string($0) }, 
                "taskId": taskId.map { .string($0) }, 
                "limit": limit.map { .int($0) }, 
                "pageToken": pageToken.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: SearchMessagesA2AResponse.self
        )
    }

    /// List named A2A contexts
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.listContexts()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listContexts(agentMailerIdentity: String? = nil, direction: ListContextsA2ARequestDirection? = nil, limit: Int? = nil, pageToken: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListContextsA2AResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/a2a/contexts",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            queryParams: [
                "direction": direction.map { .string($0.rawValue) }, 
                "limit": limit.map { .int($0) }, 
                "pageToken": pageToken.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListContextsA2AResponse.self
        )
    }

    /// Get a named A2A context and its tasks
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.getContext(contextId: "contextId")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getContext(contextId: String, agentMailerIdentity: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetContextA2AResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/a2a/contexts/\(contextId)",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            requestOptions: requestOptions,
            responseType: GetContextA2AResponse.self
        )
    }

    /// Rename an A2A context
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.renameContext(
    ///         contextId: "contextId",
    ///         request: .init(name: "name")
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func renameContext(contextId: String, agentMailerIdentity: String? = nil, request: Requests.A2AContextRename, requestOptions: RequestOptions? = nil) async throws -> RenameContextA2AResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/a2a/contexts/\(contextId)",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: RenameContextA2AResponse.self
        )
    }

    /// Search the A2A agent directory
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.searchDirectory()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func searchDirectory(scope: SearchDirectoryA2ARequestScope? = nil, q: String? = nil, verifiedDomain: String? = nil, limit: Int? = nil, pageToken: String? = nil, requestOptions: RequestOptions? = nil) async throws -> SearchDirectoryA2AResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/a2a/directory",
            queryParams: [
                "scope": scope.map { .string($0.rawValue) }, 
                "q": q.map { .string($0) }, 
                "verifiedDomain": verifiedDomain.map { .string($0) }, 
                "limit": limit.map { .int($0) }, 
                "pageToken": pageToken.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: SearchDirectoryA2AResponse.self
        )
    }

    /// Discovers and calls an external HTTPS A2A 1.0 JSONRPC Agent Card with outbound policy and safety screening. Optional remoteAuthorization is forwarded once and never persisted or logged.
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.callExternal(request: .init(
    ///         targetCardUrl: "targetCardUrl",
    ///         message: A2AExternalCallMessage(
    ///             messageId: "messageId",
    ///             role: .roleUser,
    ///             parts: [
    ///                 A2AExternalCallMessagePartsItem(
    ///
    ///                 )
    ///             ]
    ///         )
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func callExternal(agentMailerIdentity: String? = nil, request: Requests.A2AExternalCall, requestOptions: RequestOptions? = nil) async throws -> CallExternalA2AResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/a2a/call",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: CallExternalA2AResponse.self
        )
    }

    /// Preview a cross-org A2A connection invitation
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.previewInvitation(token: "token")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func previewInvitation(token: String, requestOptions: RequestOptions? = nil) async throws -> A2AInvitationPreview {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/a2a/invitations/\(token)",
            requestOptions: requestOptions,
            responseType: A2AInvitationPreview.self
        )
    }

    /// Profile metadata only (name, description, skills). Policy settings require workspace admin dashboard routes and return 403 a2a_admin_required on agent credentials.
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.a2A.updateIdentity(request: .init())
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func updateIdentity(agentMailerIdentity: String? = nil, request: Requests.A2AAgentProfileSettings, requestOptions: RequestOptions? = nil) async throws -> [String: JSONValue] {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/a2a/identity",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: [String: JSONValue].self
        )
    }
}