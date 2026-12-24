import Foundation

public struct ListPushConfigsA2AResponse: Codable, Hashable, Sendable {
    public let pushConfigs: [A2APushConfig]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        pushConfigs: [A2APushConfig],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.pushConfigs = pushConfigs
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.pushConfigs = try container.decode([A2APushConfig].self, forKey: .pushConfigs)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.pushConfigs, forKey: .pushConfigs)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case pushConfigs
    }
}