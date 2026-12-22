import Foundation

public final class ContactsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// List visible confirmed contacts
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.contacts.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(agentMailerIdentity: String? = nil, q: String? = nil, limit: Int? = nil, pageToken: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListContactsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/contacts",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            queryParams: [
                "q": q.map { .string($0) }, 
                "limit": limit.map { .int($0) }, 
                "pageToken": pageToken.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListContactsResponse.self
        )
    }

    /// Create a confirmed contact
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.contacts.create(request: .init())
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(agentMailerIdentity: String? = nil, request: Requests.ContactCreate, requestOptions: RequestOptions? = nil) async throws -> CreateContactsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/contacts",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: CreateContactsResponse.self
        )
    }

    /// Reverse-lookup visible contacts
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.contacts.lookup()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func lookup(agentMailerIdentity: String? = nil, email: String? = nil, emailContains: String? = nil, emailDomain: String? = nil, a2AHandle: String? = nil, a2ACardUrl: String? = nil, requestOptions: RequestOptions? = nil) async throws -> LookupContactsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/contacts/lookup",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            queryParams: [
                "email": email.map { .string($0) }, 
                "emailContains": emailContains.map { .string($0) }, 
                "emailDomain": emailDomain.map { .string($0) }, 
                "a2aHandle": a2AHandle.map { .string($0) }, 
                "a2aCardUrl": a2ACardUrl.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: LookupContactsResponse.self
        )
    }

    /// Get a visible confirmed contact
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.contacts.get(contactId: "contactId")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(contactId: String, agentMailerIdentity: String? = nil, requestOptions: RequestOptions? = nil) async throws -> GetContactsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/contacts/\(contactId)",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            requestOptions: requestOptions,
            responseType: GetContactsResponse.self
        )
    }

    /// Update a contact profile or channel deltas
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.contacts.update(
    ///         contactId: "contactId",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(contactId: String, agentMailerIdentity: String? = nil, request: Requests.ContactAgentUpdate, requestOptions: RequestOptions? = nil) async throws -> UpdateContactsResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/contacts/\(contactId)",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            body: request,
            requestOptions: requestOptions,
            responseType: UpdateContactsResponse.self
        )
    }
}