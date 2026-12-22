import Foundation

public struct A2AMessageSearchHit: Codable, Hashable, Sendable {
    public let id: String
    public let taskId: String
    public let contextId: String
    public let contextName: Nullable<String>?
    public let role: A2AMessageSearchHitRole
    public let authorIdentityId: Nullable<String>?
    public let authorHandle: Nullable<String>?
    public let externalAuthorLabel: Nullable<String>?
    public let extractedText: String
    public let message: [String: JSONValue]
    public let createdAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        taskId: String,
        contextId: String,
        contextName: Nullable<String>? = nil,
        role: A2AMessageSearchHitRole,
        authorIdentityId: Nullable<String>? = nil,
        authorHandle: Nullable<String>? = nil,
        externalAuthorLabel: Nullable<String>? = nil,
        extractedText: String,
        message: [String: JSONValue],
        createdAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.taskId = taskId
        self.contextId = contextId
        self.contextName = contextName
        self.role = role
        self.authorIdentityId = authorIdentityId
        self.authorHandle = authorHandle
        self.externalAuthorLabel = externalAuthorLabel
        self.extractedText = extractedText
        self.message = message
        self.createdAt = createdAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.taskId = try container.decode(String.self, forKey: .taskId)
        self.contextId = try container.decode(String.self, forKey: .contextId)
        self.contextName = try container.decodeNullableIfPresent(String.self, forKey: .contextName)
        self.role = try container.decode(A2AMessageSearchHitRole.self, forKey: .role)
        self.authorIdentityId = try container.decodeNullableIfPresent(String.self, forKey: .authorIdentityId)
        self.authorHandle = try container.decodeNullableIfPresent(String.self, forKey: .authorHandle)
        self.externalAuthorLabel = try container.decodeNullableIfPresent(String.self, forKey: .externalAuthorLabel)
        self.extractedText = try container.decode(String.self, forKey: .extractedText)
        self.message = try container.decode([String: JSONValue].self, forKey: .message)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.taskId, forKey: .taskId)
        try container.encode(self.contextId, forKey: .contextId)
        try container.encodeNullableIfPresent(self.contextName, forKey: .contextName)
        try container.encode(self.role, forKey: .role)
        try container.encodeNullableIfPresent(self.authorIdentityId, forKey: .authorIdentityId)
        try container.encodeNullableIfPresent(self.authorHandle, forKey: .authorHandle)
        try container.encodeNullableIfPresent(self.externalAuthorLabel, forKey: .externalAuthorLabel)
        try container.encode(self.extractedText, forKey: .extractedText)
        try container.encode(self.message, forKey: .message)
        try container.encode(self.createdAt, forKey: .createdAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case taskId
        case contextId
        case contextName
        case role
        case authorIdentityId
        case authorHandle
        case externalAuthorLabel
        case extractedText
        case message
        case createdAt
    }
}