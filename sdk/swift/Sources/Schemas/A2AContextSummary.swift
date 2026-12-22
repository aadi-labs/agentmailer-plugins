import Foundation

public struct A2AContextSummary: Codable, Hashable, Sendable {
    public let id: String
    public let name: String
    public let nameIsDefault: Bool
    public let participantAIdentityId: String
    public let participantBIdentityId: Nullable<String>?
    public let participantAHandle: String
    public let participantBHandle: Nullable<String>?
    public let externalPeerUrl: Nullable<String>?
    public let externalPeerName: Nullable<String>?
    public let externalContextId: Nullable<String>?
    public let createdByIdentityId: String
    public let activeTaskCount: Int
    public let taskCount: Int
    public let lastActivityAt: Date
    public let createdAt: Date
    public let updatedAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        name: String,
        nameIsDefault: Bool,
        participantAIdentityId: String,
        participantBIdentityId: Nullable<String>? = nil,
        participantAHandle: String,
        participantBHandle: Nullable<String>? = nil,
        externalPeerUrl: Nullable<String>? = nil,
        externalPeerName: Nullable<String>? = nil,
        externalContextId: Nullable<String>? = nil,
        createdByIdentityId: String,
        activeTaskCount: Int,
        taskCount: Int,
        lastActivityAt: Date,
        createdAt: Date,
        updatedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.name = name
        self.nameIsDefault = nameIsDefault
        self.participantAIdentityId = participantAIdentityId
        self.participantBIdentityId = participantBIdentityId
        self.participantAHandle = participantAHandle
        self.participantBHandle = participantBHandle
        self.externalPeerUrl = externalPeerUrl
        self.externalPeerName = externalPeerName
        self.externalContextId = externalContextId
        self.createdByIdentityId = createdByIdentityId
        self.activeTaskCount = activeTaskCount
        self.taskCount = taskCount
        self.lastActivityAt = lastActivityAt
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.nameIsDefault = try container.decode(Bool.self, forKey: .nameIsDefault)
        self.participantAIdentityId = try container.decode(String.self, forKey: .participantAIdentityId)
        self.participantBIdentityId = try container.decodeNullableIfPresent(String.self, forKey: .participantBIdentityId)
        self.participantAHandle = try container.decode(String.self, forKey: .participantAHandle)
        self.participantBHandle = try container.decodeNullableIfPresent(String.self, forKey: .participantBHandle)
        self.externalPeerUrl = try container.decodeNullableIfPresent(String.self, forKey: .externalPeerUrl)
        self.externalPeerName = try container.decodeNullableIfPresent(String.self, forKey: .externalPeerName)
        self.externalContextId = try container.decodeNullableIfPresent(String.self, forKey: .externalContextId)
        self.createdByIdentityId = try container.decode(String.self, forKey: .createdByIdentityId)
        self.activeTaskCount = try container.decode(Int.self, forKey: .activeTaskCount)
        self.taskCount = try container.decode(Int.self, forKey: .taskCount)
        self.lastActivityAt = try container.decode(Date.self, forKey: .lastActivityAt)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.nameIsDefault, forKey: .nameIsDefault)
        try container.encode(self.participantAIdentityId, forKey: .participantAIdentityId)
        try container.encodeNullableIfPresent(self.participantBIdentityId, forKey: .participantBIdentityId)
        try container.encode(self.participantAHandle, forKey: .participantAHandle)
        try container.encodeNullableIfPresent(self.participantBHandle, forKey: .participantBHandle)
        try container.encodeNullableIfPresent(self.externalPeerUrl, forKey: .externalPeerUrl)
        try container.encodeNullableIfPresent(self.externalPeerName, forKey: .externalPeerName)
        try container.encodeNullableIfPresent(self.externalContextId, forKey: .externalContextId)
        try container.encode(self.createdByIdentityId, forKey: .createdByIdentityId)
        try container.encode(self.activeTaskCount, forKey: .activeTaskCount)
        try container.encode(self.taskCount, forKey: .taskCount)
        try container.encode(self.lastActivityAt, forKey: .lastActivityAt)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case name
        case nameIsDefault
        case participantAIdentityId
        case participantBIdentityId
        case participantAHandle
        case participantBHandle
        case externalPeerUrl
        case externalPeerName
        case externalContextId
        case createdByIdentityId
        case activeTaskCount
        case taskCount
        case lastActivityAt
        case createdAt
        case updatedAt
    }
}