import Foundation

public struct Suppression: Codable, Hashable, Sendable {
    public let id: String
    public let organizationId: String
    public let email: String
    public let reason: SuppressionReason
    public let bounceSubType: Nullable<String>
    public let diagnosticCode: Nullable<String>
    public let sourceMessageId: Nullable<String>
    public let sourceInboxId: Nullable<String>
    public let note: Nullable<String>
    public let createdAt: String
    public let updatedAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        organizationId: String,
        email: String,
        reason: SuppressionReason,
        bounceSubType: Nullable<String>,
        diagnosticCode: Nullable<String>,
        sourceMessageId: Nullable<String>,
        sourceInboxId: Nullable<String>,
        note: Nullable<String>,
        createdAt: String,
        updatedAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.organizationId = organizationId
        self.email = email
        self.reason = reason
        self.bounceSubType = bounceSubType
        self.diagnosticCode = diagnosticCode
        self.sourceMessageId = sourceMessageId
        self.sourceInboxId = sourceInboxId
        self.note = note
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.organizationId = try container.decode(String.self, forKey: .organizationId)
        self.email = try container.decode(String.self, forKey: .email)
        self.reason = try container.decode(SuppressionReason.self, forKey: .reason)
        self.bounceSubType = try container.decode(Nullable<String>.self, forKey: .bounceSubType)
        self.diagnosticCode = try container.decode(Nullable<String>.self, forKey: .diagnosticCode)
        self.sourceMessageId = try container.decode(Nullable<String>.self, forKey: .sourceMessageId)
        self.sourceInboxId = try container.decode(Nullable<String>.self, forKey: .sourceInboxId)
        self.note = try container.decode(Nullable<String>.self, forKey: .note)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.organizationId, forKey: .organizationId)
        try container.encode(self.email, forKey: .email)
        try container.encode(self.reason, forKey: .reason)
        try container.encode(self.bounceSubType, forKey: .bounceSubType)
        try container.encode(self.diagnosticCode, forKey: .diagnosticCode)
        try container.encode(self.sourceMessageId, forKey: .sourceMessageId)
        try container.encode(self.sourceInboxId, forKey: .sourceInboxId)
        try container.encode(self.note, forKey: .note)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case organizationId
        case email
        case reason
        case bounceSubType
        case diagnosticCode
        case sourceMessageId
        case sourceInboxId
        case note
        case createdAt
        case updatedAt
    }
}