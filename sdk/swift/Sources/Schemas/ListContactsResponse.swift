import Foundation

public struct ListContactsResponse: Codable, Hashable, Sendable {
    public let contacts: [Contact]
    public let nextPageToken: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        contacts: [Contact],
        nextPageToken: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.contacts = contacts
        self.nextPageToken = nextPageToken
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.contacts = try container.decode([Contact].self, forKey: .contacts)
        self.nextPageToken = try container.decodeIfPresent(String.self, forKey: .nextPageToken)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.contacts, forKey: .contacts)
        try container.encodeIfPresent(self.nextPageToken, forKey: .nextPageToken)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case contacts
        case nextPageToken
    }
}