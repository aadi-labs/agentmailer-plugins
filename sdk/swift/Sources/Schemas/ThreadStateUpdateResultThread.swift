import Foundation

public struct ThreadStateUpdateResultThread: Codable, Hashable, Sendable {
    public let id: String
    public let subject: String
    public let participants: [ThreadStateUpdateResultThreadParticipantsItem]
    public let messageCount: Int
    public let unreadCount: Int?
    public let isStarred: Bool?
    public let isArchived: Bool?
    public let linkedA2AContexts: [ThreadStateUpdateResultThreadLinkedA2AContextsItem]?
    public let lastMessageAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        subject: String,
        participants: [ThreadStateUpdateResultThreadParticipantsItem],
        messageCount: Int,
        unreadCount: Int? = nil,
        isStarred: Bool? = nil,
        isArchived: Bool? = nil,
        linkedA2AContexts: [ThreadStateUpdateResultThreadLinkedA2AContextsItem]? = nil,
        lastMessageAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.subject = subject
        self.participants = participants
        self.messageCount = messageCount
        self.unreadCount = unreadCount
        self.isStarred = isStarred
        self.isArchived = isArchived
        self.linkedA2AContexts = linkedA2AContexts
        self.lastMessageAt = lastMessageAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.subject = try container.decode(String.self, forKey: .subject)
        self.participants = try container.decode([ThreadStateUpdateResultThreadParticipantsItem].self, forKey: .participants)
        self.messageCount = try container.decode(Int.self, forKey: .messageCount)
        self.unreadCount = try container.decodeIfPresent(Int.self, forKey: .unreadCount)
        self.isStarred = try container.decodeIfPresent(Bool.self, forKey: .isStarred)
        self.isArchived = try container.decodeIfPresent(Bool.self, forKey: .isArchived)
        self.linkedA2AContexts = try container.decodeIfPresent([ThreadStateUpdateResultThreadLinkedA2AContextsItem].self, forKey: .linkedA2AContexts)
        self.lastMessageAt = try container.decode(Date.self, forKey: .lastMessageAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.subject, forKey: .subject)
        try container.encode(self.participants, forKey: .participants)
        try container.encode(self.messageCount, forKey: .messageCount)
        try container.encodeIfPresent(self.unreadCount, forKey: .unreadCount)
        try container.encodeIfPresent(self.isStarred, forKey: .isStarred)
        try container.encodeIfPresent(self.isArchived, forKey: .isArchived)
        try container.encodeIfPresent(self.linkedA2AContexts, forKey: .linkedA2AContexts)
        try container.encode(self.lastMessageAt, forKey: .lastMessageAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case subject
        case participants
        case messageCount
        case unreadCount
        case isStarred
        case isArchived
        case linkedA2AContexts
        case lastMessageAt
    }
}