import Foundation

public struct CreateA2APushConfigRequestAuthentication: Codable, Hashable, Sendable {
    public let schemes: [CreateA2APushConfigRequestAuthenticationSchemesItem]
    public let credentials: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        schemes: [CreateA2APushConfigRequestAuthenticationSchemesItem],
        credentials: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.schemes = schemes
        self.credentials = credentials
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.schemes = try container.decode([CreateA2APushConfigRequestAuthenticationSchemesItem].self, forKey: .schemes)
        self.credentials = try container.decodeIfPresent(String.self, forKey: .credentials)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.schemes, forKey: .schemes)
        try container.encodeIfPresent(self.credentials, forKey: .credentials)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case schemes
        case credentials
    }
}