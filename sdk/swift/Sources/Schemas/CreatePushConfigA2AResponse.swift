import Foundation

public struct CreatePushConfigA2AResponse: Codable, Hashable, Sendable {
    public let pushConfig: A2APushConfig
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        pushConfig: A2APushConfig,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.pushConfig = pushConfig
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.pushConfig = try container.decode(A2APushConfig.self, forKey: .pushConfig)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.pushConfig, forKey: .pushConfig)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case pushConfig
    }
}