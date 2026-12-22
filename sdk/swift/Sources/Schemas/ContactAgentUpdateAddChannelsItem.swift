import Foundation

public struct ContactAgentUpdateAddChannelsItem: Codable, Hashable, Sendable {
    public let kind: ContactAgentUpdateAddChannelsItemKind
    public let value: String
    public let label: Nullable<String>?
    public let isPrimary: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        kind: ContactAgentUpdateAddChannelsItemKind,
        value: String,
        label: Nullable<String>? = nil,
        isPrimary: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.kind = kind
        self.value = value
        self.label = label
        self.isPrimary = isPrimary
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.kind = try container.decode(ContactAgentUpdateAddChannelsItemKind.self, forKey: .kind)
        self.value = try container.decode(String.self, forKey: .value)
        self.label = try container.decodeNullableIfPresent(String.self, forKey: .label)
        self.isPrimary = try container.decodeIfPresent(Bool.self, forKey: .isPrimary)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.kind, forKey: .kind)
        try container.encode(self.value, forKey: .value)
        try container.encodeNullableIfPresent(self.label, forKey: .label)
        try container.encodeIfPresent(self.isPrimary, forKey: .isPrimary)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case kind
        case value
        case label
        case isPrimary
    }
}