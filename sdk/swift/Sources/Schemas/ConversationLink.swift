import Foundation

public struct ConversationLink: Codable, Hashable, Sendable {
    public let id: String
    public let organizationId: String
    public let emailThreadId: String
    public let a2AContextId: String
    public let createdByIdentityId: Nullable<String>
    public let createdByUserId: Nullable<String>
    public let note: Nullable<String>
    public let createdAt: Date
    public let thread: ConversationLinkThread?
    public let a2AContext: ConversationLinkA2AContext?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        organizationId: String,
        emailThreadId: String,
        a2AContextId: String,
        createdByIdentityId: Nullable<String>,
        createdByUserId: Nullable<String>,
        note: Nullable<String>,
        createdAt: Date,
        thread: ConversationLinkThread? = nil,
        a2AContext: ConversationLinkA2AContext? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.organizationId = organizationId
        self.emailThreadId = emailThreadId
        self.a2AContextId = a2AContextId
        self.createdByIdentityId = createdByIdentityId
        self.createdByUserId = createdByUserId
        self.note = note
        self.createdAt = createdAt
        self.thread = thread
        self.a2AContext = a2AContext
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.organizationId = try container.decode(String.self, forKey: .organizationId)
        self.emailThreadId = try container.decode(String.self, forKey: .emailThreadId)
        self.a2AContextId = try container.decode(String.self, forKey: .a2AContextId)
        self.createdByIdentityId = try container.decode(Nullable<String>.self, forKey: .createdByIdentityId)
        self.createdByUserId = try container.decode(Nullable<String>.self, forKey: .createdByUserId)
        self.note = try container.decode(Nullable<String>.self, forKey: .note)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.thread = try container.decodeIfPresent(ConversationLinkThread.self, forKey: .thread)
        self.a2AContext = try container.decodeIfPresent(ConversationLinkA2AContext.self, forKey: .a2AContext)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.organizationId, forKey: .organizationId)
        try container.encode(self.emailThreadId, forKey: .emailThreadId)
        try container.encode(self.a2AContextId, forKey: .a2AContextId)
        try container.encode(self.createdByIdentityId, forKey: .createdByIdentityId)
        try container.encode(self.createdByUserId, forKey: .createdByUserId)
        try container.encode(self.note, forKey: .note)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encodeIfPresent(self.thread, forKey: .thread)
        try container.encodeIfPresent(self.a2AContext, forKey: .a2AContext)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case organizationId
        case emailThreadId
        case a2AContextId = "a2aContextId"
        case createdByIdentityId
        case createdByUserId
        case note
        case createdAt
        case thread
        case a2AContext = "a2aContext"
    }
}