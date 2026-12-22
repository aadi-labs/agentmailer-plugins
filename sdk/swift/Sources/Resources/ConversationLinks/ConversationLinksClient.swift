import Foundation

public final class ConversationLinksClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Requires messages:read or a2a:read.
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.conversationLinks.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(agentMailerIdentity: String? = nil, threadId: String? = nil, contextId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListConversationLinksResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/conversation-links",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            queryParams: [
                "threadId": threadId.map { .string($0) }, 
                "contextId": contextId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListConversationLinksResponse.self
        )
    }

    /// Requires both messages:write and a2a:read.
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.conversationLinks.create(request: .init(
    ///         emailThreadId: "emailThreadId",
    ///         a2AContextId: "a2aContextId"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(agentMailerIdentity: String? = nil, request: Requests.ConversationLinkCreate, requestOptions: RequestOptions? = nil) async throws -> CreateConversationLinksResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/conversation-links",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: CreateConversationLinksResponse.self
        )
    }

    /// Delete a conversation link
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.conversationLinks.delete(linkId: "linkId")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(linkId: String, agentMailerIdentity: String? = nil, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/conversation-links/\(linkId)",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            requestOptions: requestOptions
        )
    }
}