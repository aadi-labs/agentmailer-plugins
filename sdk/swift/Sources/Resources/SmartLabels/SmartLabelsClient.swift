import Foundation

public final class SmartLabelsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// List AI Smart Labels
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.smartLabels.list()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func list(podId: String? = nil, inboxId: String? = nil, enabled: Bool? = nil, requestOptions: RequestOptions? = nil) async throws -> ListSmartLabelsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/smart-labels",
            queryParams: [
                "podId": podId.map { .string($0) }, 
                "inboxId": inboxId.map { .string($0) }, 
                "enabled": enabled.map { .bool($0) }
            ],
            requestOptions: requestOptions,
            responseType: ListSmartLabelsResponse.self
        )
    }

    /// Create an AI Smart Label
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.smartLabels.create(request: .init(
    ///         name: "name",
    ///         labelName: "labelName",
    ///         prompt: "prompt"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(request: Requests.CreateSmartLabelRequest, requestOptions: RequestOptions? = nil) async throws -> CreateSmartLabelsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/smart-labels",
            body: request,
            requestOptions: requestOptions,
            responseType: CreateSmartLabelsResponse.self
        )
    }

    /// Requires both labels:read and messages:read. Evaluates a draft Smart Label prompt against recent inbound messages without modifying labels.
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.smartLabels.preview(request: .init(prompt: "prompt"))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func preview(request: Requests.PreviewSmartLabelRequest, requestOptions: RequestOptions? = nil) async throws -> PreviewSmartLabelResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/smart-labels/preview",
            body: request,
            requestOptions: requestOptions,
            responseType: PreviewSmartLabelResponse.self
        )
    }

    /// Get an AI Smart Label
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.smartLabels.get(smartLabelId: "smartLabelId")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(smartLabelId: String, requestOptions: RequestOptions? = nil) async throws -> GetSmartLabelsResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/smart-labels/\(smartLabelId)",
            requestOptions: requestOptions,
            responseType: GetSmartLabelsResponse.self
        )
    }

    /// Delete an AI Smart Label
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.smartLabels.delete(smartLabelId: "smartLabelId")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(smartLabelId: String, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/smart-labels/\(smartLabelId)",
            requestOptions: requestOptions
        )
    }

    /// Update an AI Smart Label
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.smartLabels.update(
    ///         smartLabelId: "smartLabelId",
    ///         request: .init()
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func update(smartLabelId: String, request: Requests.UpdateSmartLabelRequest, requestOptions: RequestOptions? = nil) async throws -> UpdateSmartLabelsResponse {
        return try await httpClient.performRequest(
            method: .patch,
            path: "/v1/smart-labels/\(smartLabelId)",
            body: request,
            requestOptions: requestOptions,
            responseType: UpdateSmartLabelsResponse.self
        )
    }
}