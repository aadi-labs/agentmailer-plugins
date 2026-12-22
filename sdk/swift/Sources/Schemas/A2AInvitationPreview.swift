import Foundation

public struct A2AInvitationPreview: Codable, Hashable, Sendable {
    public let status: A2AInvitationPreviewStatus
    public let expiresAt: Date
    public let boundEmailMasked: Nullable<String>
    public let peers: [A2AInvitationPreviewPeersItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        status: A2AInvitationPreviewStatus,
        expiresAt: Date,
        boundEmailMasked: Nullable<String>,
        peers: [A2AInvitationPreviewPeersItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.status = status
        self.expiresAt = expiresAt
        self.boundEmailMasked = boundEmailMasked
        self.peers = peers
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decode(A2AInvitationPreviewStatus.self, forKey: .status)
        self.expiresAt = try container.decode(Date.self, forKey: .expiresAt)
        self.boundEmailMasked = try container.decode(Nullable<String>.self, forKey: .boundEmailMasked)
        self.peers = try container.decode([A2AInvitationPreviewPeersItem].self, forKey: .peers)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.expiresAt, forKey: .expiresAt)
        try container.encode(self.boundEmailMasked, forKey: .boundEmailMasked)
        try container.encode(self.peers, forKey: .peers)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case status
        case expiresAt
        case boundEmailMasked
        case peers
    }
}