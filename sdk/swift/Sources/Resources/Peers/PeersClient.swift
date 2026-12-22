import Foundation

public final class PeersClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Requires a2a:read or messages:read. Resolving by contactId additionally requires contacts:read.
    ///
    /// ```swift
    /// import Foundation
    /// import AgentMailer
    ///
    /// private func main() async throws {
    ///     let client = AgentMailer(apiKey: "<token>")
    ///
    ///     _ = try await client.peers.resolve()
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter agentMailerIdentity: An owned caller handle; required when the credential owns multiple identities.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func resolve(agentMailerIdentity: String? = nil, email: String? = nil, handle: String? = nil, contactId: String? = nil, inboxId: String? = nil, requestOptions: RequestOptions? = nil) async throws -> PeerResolution {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/peers/resolve",
            headers: [
                "AgentMailer-Identity": agentMailerIdentity
            ],
            queryParams: [
                "email": email.map { .string($0) }, 
                "handle": handle.map { .string($0) }, 
                "contactId": contactId.map { .string($0) }, 
                "inboxId": inboxId.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: PeerResolution.self
        )
    }
}