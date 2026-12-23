import Foundation

public final class SuppressionsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// List organization email suppressions
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.suppressions.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(reason: ListSuppressionsRequestReason? = nil, query: String? = nil, limit: Int? = nil, cursor: String? = nil, requestOptions: RequestOptions? = nil) async throws -> ListSuppressionsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/suppressions",
            queryParams: [
                "reason": reason.map { .string($0.rawValue) }, 
                "query": query.map { .string($0) }, 
                "limit": limit.map { .int($0) }, 
                "cursor": cursor.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListSuppressionsResponse.self
        )
    }

    /// Create or update a manual email suppression
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.suppressions.create(request: .init(email: "email"))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateSuppressionRequest, requestOptions: RequestOptions? = nil) async throws -> CreateSuppressionsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/suppressions",
            body: request,
            requestOptions: requestOptions,
            responseType: CreateSuppressionsResponse.self
        )
    }

    /// Delete an email suppression by ID or email address
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.suppressions.delete(target: "target")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter target: Suppression ID (sup_...) or URL-encoded email address
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(target: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/suppressions/\(target)",
            requestOptions: requestOptions
        )
    }
}