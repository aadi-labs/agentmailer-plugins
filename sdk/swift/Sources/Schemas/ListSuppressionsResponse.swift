import Foundation

public struct ListSuppressionsResponse: Codable, Hashable, Sendable {
    public let suppressions: [Suppression]
    public let nextCursor: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        suppressions: [Suppression],
        nextCursor: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.suppressions = suppressions
        self.nextCursor = nextCursor
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.suppressions = try container.decode([Suppression].self, forKey: .suppressions)
        self.nextCursor = try container.decodeIfPresent(String.self, forKey: .nextCursor)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.suppressions, forKey: .suppressions)
        try container.encodeIfPresent(self.nextCursor, forKey: .nextCursor)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case suppressions
        case nextCursor
    }
}