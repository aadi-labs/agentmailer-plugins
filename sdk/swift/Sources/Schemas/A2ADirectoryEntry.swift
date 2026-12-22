import Foundation

public struct A2ADirectoryEntry: Codable, Hashable, Sendable {
    public let id: String
    public let handle: String
    public let name: String
    public let description: String
    public let skills: [[String: JSONValue]]
    public let publiclyDiscoverable: Bool
    public let inboundFilterMode: A2ADirectoryEntryInboundFilterMode
    public let verifiedDomain: Nullable<A2ADirectoryEntryVerifiedDomain>?
    public let cardUrl: String
    public let rpcUrl: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        handle: String,
        name: String,
        description: String,
        skills: [[String: JSONValue]],
        publiclyDiscoverable: Bool,
        inboundFilterMode: A2ADirectoryEntryInboundFilterMode,
        verifiedDomain: Nullable<A2ADirectoryEntryVerifiedDomain>? = nil,
        cardUrl: String,
        rpcUrl: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.handle = handle
        self.name = name
        self.description = description
        self.skills = skills
        self.publiclyDiscoverable = publiclyDiscoverable
        self.inboundFilterMode = inboundFilterMode
        self.verifiedDomain = verifiedDomain
        self.cardUrl = cardUrl
        self.rpcUrl = rpcUrl
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.handle = try container.decode(String.self, forKey: .handle)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decode(String.self, forKey: .description)
        self.skills = try container.decode([[String: JSONValue]].self, forKey: .skills)
        self.publiclyDiscoverable = try container.decode(Bool.self, forKey: .publiclyDiscoverable)
        self.inboundFilterMode = try container.decode(A2ADirectoryEntryInboundFilterMode.self, forKey: .inboundFilterMode)
        self.verifiedDomain = try container.decodeNullableIfPresent(A2ADirectoryEntryVerifiedDomain.self, forKey: .verifiedDomain)
        self.cardUrl = try container.decode(String.self, forKey: .cardUrl)
        self.rpcUrl = try container.decode(String.self, forKey: .rpcUrl)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.handle, forKey: .handle)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.skills, forKey: .skills)
        try container.encode(self.publiclyDiscoverable, forKey: .publiclyDiscoverable)
        try container.encode(self.inboundFilterMode, forKey: .inboundFilterMode)
        try container.encodeNullableIfPresent(self.verifiedDomain, forKey: .verifiedDomain)
        try container.encode(self.cardUrl, forKey: .cardUrl)
        try container.encode(self.rpcUrl, forKey: .rpcUrl)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case handle
        case name
        case description
        case skills
        case publiclyDiscoverable
        case inboundFilterMode
        case verifiedDomain
        case cardUrl
        case rpcUrl
    }
}