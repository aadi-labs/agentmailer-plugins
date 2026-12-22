import Foundation

public struct ConversationLinkA2AContext: Codable, Hashable, Sendable {
    public let id: String
    public let name: Nullable<String>
    public let participantAHandle: String
    public let participantBHandle: Nullable<String>
    public let externalPeerName: Nullable<String>
    public let activeTaskCount: Int
    public let lastActivityAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        name: Nullable<String>,
        participantAHandle: String,
        participantBHandle: Nullable<String>,
        externalPeerName: Nullable<String>,
        activeTaskCount: Int,
        lastActivityAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.name = name
        self.participantAHandle = participantAHandle
        self.participantBHandle = participantBHandle
        self.externalPeerName = externalPeerName
        self.activeTaskCount = activeTaskCount
        self.lastActivityAt = lastActivityAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(Nullable<String>.self, forKey: .name)
        self.participantAHandle = try container.decode(String.self, forKey: .participantAHandle)
        self.participantBHandle = try container.decode(Nullable<String>.self, forKey: .participantBHandle)
        self.externalPeerName = try container.decode(Nullable<String>.self, forKey: .externalPeerName)
        self.activeTaskCount = try container.decode(Int.self, forKey: .activeTaskCount)
        self.lastActivityAt = try container.decode(Date.self, forKey: .lastActivityAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.participantAHandle, forKey: .participantAHandle)
        try container.encode(self.participantBHandle, forKey: .participantBHandle)
        try container.encode(self.externalPeerName, forKey: .externalPeerName)
        try container.encode(self.activeTaskCount, forKey: .activeTaskCount)
        try container.encode(self.lastActivityAt, forKey: .lastActivityAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case name
        case participantAHandle
        case participantBHandle
        case externalPeerName
        case activeTaskCount
        case lastActivityAt
    }
}