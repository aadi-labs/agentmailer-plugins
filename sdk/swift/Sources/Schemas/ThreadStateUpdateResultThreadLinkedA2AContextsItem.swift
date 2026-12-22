import Foundation

public struct ThreadStateUpdateResultThreadLinkedA2AContextsItem: Codable, Hashable, Sendable {
    public let linkId: String
    public let contextId: String
    public let name: Nullable<String>
    public let peerHandle: Nullable<String>
    public let externalPeerName: Nullable<String>
    public let activeTaskCount: Int
    public let lastActivityAt: Date
    public let note: Nullable<String>
    public let createdAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        linkId: String,
        contextId: String,
        name: Nullable<String>,
        peerHandle: Nullable<String>,
        externalPeerName: Nullable<String>,
        activeTaskCount: Int,
        lastActivityAt: Date,
        note: Nullable<String>,
        createdAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.linkId = linkId
        self.contextId = contextId
        self.name = name
        self.peerHandle = peerHandle
        self.externalPeerName = externalPeerName
        self.activeTaskCount = activeTaskCount
        self.lastActivityAt = lastActivityAt
        self.note = note
        self.createdAt = createdAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.linkId = try container.decode(String.self, forKey: .linkId)
        self.contextId = try container.decode(String.self, forKey: .contextId)
        self.name = try container.decode(Nullable<String>.self, forKey: .name)
        self.peerHandle = try container.decode(Nullable<String>.self, forKey: .peerHandle)
        self.externalPeerName = try container.decode(Nullable<String>.self, forKey: .externalPeerName)
        self.activeTaskCount = try container.decode(Int.self, forKey: .activeTaskCount)
        self.lastActivityAt = try container.decode(Date.self, forKey: .lastActivityAt)
        self.note = try container.decode(Nullable<String>.self, forKey: .note)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.linkId, forKey: .linkId)
        try container.encode(self.contextId, forKey: .contextId)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.peerHandle, forKey: .peerHandle)
        try container.encode(self.externalPeerName, forKey: .externalPeerName)
        try container.encode(self.activeTaskCount, forKey: .activeTaskCount)
        try container.encode(self.lastActivityAt, forKey: .lastActivityAt)
        try container.encode(self.note, forKey: .note)
        try container.encode(self.createdAt, forKey: .createdAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case linkId
        case contextId
        case name
        case peerHandle
        case externalPeerName
        case activeTaskCount
        case lastActivityAt
        case note
        case createdAt
    }
}