import Foundation

public struct PeerResolution: Codable, Hashable, Sendable {
    public let preferredChannel: PeerResolutionPreferredChannel
    public let a2A: Nullable<PeerResolutionA2A>
    public let email: Nullable<PeerResolutionEmail>
    public let contact: Nullable<PeerResolutionContact>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        preferredChannel: PeerResolutionPreferredChannel,
        a2A: Nullable<PeerResolutionA2A>,
        email: Nullable<PeerResolutionEmail>,
        contact: Nullable<PeerResolutionContact>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.preferredChannel = preferredChannel
        self.a2A = a2A
        self.email = email
        self.contact = contact
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.preferredChannel = try container.decode(PeerResolutionPreferredChannel.self, forKey: .preferredChannel)
        self.a2A = try container.decode(Nullable<PeerResolutionA2A>.self, forKey: .a2A)
        self.email = try container.decode(Nullable<PeerResolutionEmail>.self, forKey: .email)
        self.contact = try container.decode(Nullable<PeerResolutionContact>.self, forKey: .contact)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.preferredChannel, forKey: .preferredChannel)
        try container.encode(self.a2A, forKey: .a2A)
        try container.encode(self.email, forKey: .email)
        try container.encode(self.contact, forKey: .contact)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case preferredChannel
        case a2A = "a2a"
        case email
        case contact
    }
}