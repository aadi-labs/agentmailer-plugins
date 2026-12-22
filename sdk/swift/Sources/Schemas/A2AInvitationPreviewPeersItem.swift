import Foundation

public struct A2AInvitationPreviewPeersItem: Codable, Hashable, Sendable {
    public let handle: String
    public let name: String
    public let description: String
    public let verifiedDomain: Nullable<A2AInvitationPreviewPeersItemVerifiedDomain>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        handle: String,
        name: String,
        description: String,
        verifiedDomain: Nullable<A2AInvitationPreviewPeersItemVerifiedDomain>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.handle = handle
        self.name = name
        self.description = description
        self.verifiedDomain = verifiedDomain
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.handle = try container.decode(String.self, forKey: .handle)
        self.name = try container.decode(String.self, forKey: .name)
        self.description = try container.decode(String.self, forKey: .description)
        self.verifiedDomain = try container.decode(Nullable<A2AInvitationPreviewPeersItemVerifiedDomain>.self, forKey: .verifiedDomain)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.handle, forKey: .handle)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.description, forKey: .description)
        try container.encode(self.verifiedDomain, forKey: .verifiedDomain)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case handle
        case name
        case description
        case verifiedDomain
    }
}