import Foundation

public struct CreateSuppressionsResponse: Codable, Hashable, Sendable {
    public let suppression: Suppression
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        suppression: Suppression,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.suppression = suppression
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.suppression = try container.decode(Suppression.self, forKey: .suppression)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.suppression, forKey: .suppression)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case suppression
    }
}