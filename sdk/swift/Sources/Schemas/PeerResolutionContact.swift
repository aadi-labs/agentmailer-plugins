import Foundation

public struct PeerResolutionContact: Codable, Hashable, Sendable {
    public let id: String
    public let organizationId: String
    public let givenName: Nullable<String>
    public let familyName: Nullable<String>
    public let companyName: Nullable<String>
    public let preferredName: Nullable<String>
    public let notes: Nullable<String>
    public let reviewStatus: PeerResolutionContactReviewStatus
    public let source: PeerResolutionContactSource
    public let channels: [PeerResolutionContactChannelsItem]
    public let createdAt: Date
    public let updatedAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        organizationId: String,
        givenName: Nullable<String>,
        familyName: Nullable<String>,
        companyName: Nullable<String>,
        preferredName: Nullable<String>,
        notes: Nullable<String>,
        reviewStatus: PeerResolutionContactReviewStatus,
        source: PeerResolutionContactSource,
        channels: [PeerResolutionContactChannelsItem],
        createdAt: Date,
        updatedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.organizationId = organizationId
        self.givenName = givenName
        self.familyName = familyName
        self.companyName = companyName
        self.preferredName = preferredName
        self.notes = notes
        self.reviewStatus = reviewStatus
        self.source = source
        self.channels = channels
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.organizationId = try container.decode(String.self, forKey: .organizationId)
        self.givenName = try container.decode(Nullable<String>.self, forKey: .givenName)
        self.familyName = try container.decode(Nullable<String>.self, forKey: .familyName)
        self.companyName = try container.decode(Nullable<String>.self, forKey: .companyName)
        self.preferredName = try container.decode(Nullable<String>.self, forKey: .preferredName)
        self.notes = try container.decode(Nullable<String>.self, forKey: .notes)
        self.reviewStatus = try container.decode(PeerResolutionContactReviewStatus.self, forKey: .reviewStatus)
        self.source = try container.decode(PeerResolutionContactSource.self, forKey: .source)
        self.channels = try container.decode([PeerResolutionContactChannelsItem].self, forKey: .channels)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.organizationId, forKey: .organizationId)
        try container.encode(self.givenName, forKey: .givenName)
        try container.encode(self.familyName, forKey: .familyName)
        try container.encode(self.companyName, forKey: .companyName)
        try container.encode(self.preferredName, forKey: .preferredName)
        try container.encode(self.notes, forKey: .notes)
        try container.encode(self.reviewStatus, forKey: .reviewStatus)
        try container.encode(self.source, forKey: .source)
        try container.encode(self.channels, forKey: .channels)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case organizationId
        case givenName
        case familyName
        case companyName
        case preferredName
        case notes
        case reviewStatus
        case source
        case channels
        case createdAt
        case updatedAt
    }
}