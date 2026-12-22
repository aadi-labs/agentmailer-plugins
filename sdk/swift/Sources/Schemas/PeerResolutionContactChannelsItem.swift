import Foundation

public struct PeerResolutionContactChannelsItem: Codable, Hashable, Sendable {
    public let id: String
    public let contactId: String
    public let kind: PeerResolutionContactChannelsItemKind
    public let value: String
    public let label: Nullable<String>
    public let isPrimary: Bool
    public let createdAt: Date
    public let updatedAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        contactId: String,
        kind: PeerResolutionContactChannelsItemKind,
        value: String,
        label: Nullable<String>,
        isPrimary: Bool,
        createdAt: Date,
        updatedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.contactId = contactId
        self.kind = kind
        self.value = value
        self.label = label
        self.isPrimary = isPrimary
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.contactId = try container.decode(String.self, forKey: .contactId)
        self.kind = try container.decode(PeerResolutionContactChannelsItemKind.self, forKey: .kind)
        self.value = try container.decode(String.self, forKey: .value)
        self.label = try container.decode(Nullable<String>.self, forKey: .label)
        self.isPrimary = try container.decode(Bool.self, forKey: .isPrimary)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.contactId, forKey: .contactId)
        try container.encode(self.kind, forKey: .kind)
        try container.encode(self.value, forKey: .value)
        try container.encode(self.label, forKey: .label)
        try container.encode(self.isPrimary, forKey: .isPrimary)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case contactId
        case kind
        case value
        case label
        case isPrimary
        case createdAt
        case updatedAt
    }
}