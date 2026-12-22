import Foundation

public struct ListContextsA2AResponse: Codable, Hashable, Sendable {
    public let contexts: [A2AContextSummary]
    public let nextPageToken: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        contexts: [A2AContextSummary],
        nextPageToken: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.contexts = contexts
        self.nextPageToken = nextPageToken
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.contexts = try container.decode([A2AContextSummary].self, forKey: .contexts)
        self.nextPageToken = try container.decode(String.self, forKey: .nextPageToken)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.contexts, forKey: .contexts)
        try container.encode(self.nextPageToken, forKey: .nextPageToken)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case contexts
        case nextPageToken
    }
}