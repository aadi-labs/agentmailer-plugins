import Foundation

public final class DeliverabilityClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Get outbound deliverability health summary
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.deliverability.summary()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func summary(podId: String? = nil, inboxId: String? = nil, range: SummaryDeliverabilityRequestRange? = nil, requestOptions: RequestOptions? = nil) async throws -> DeliverabilitySummary {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/deliverability",
            queryParams: [
                "podId": podId.map { .string($0) }, 
                "inboxId": inboxId.map { .string($0) }, 
                "range": range.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: DeliverabilitySummary.self
        )
    }
}