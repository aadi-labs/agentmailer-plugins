import Foundation

extension Requests {
    public struct ContactCreate: Codable, Hashable, Sendable {
        public let givenName: Nullable<String>?
        public let familyName: Nullable<String>?
        public let companyName: Nullable<String>?
        public let preferredName: Nullable<String>?
        public let notes: Nullable<String>?
        public let channels: [ContactCreateChannelsItem]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            givenName: Nullable<String>? = nil,
            familyName: Nullable<String>? = nil,
            companyName: Nullable<String>? = nil,
            preferredName: Nullable<String>? = nil,
            notes: Nullable<String>? = nil,
            channels: [ContactCreateChannelsItem]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.givenName = givenName
            self.familyName = familyName
            self.companyName = companyName
            self.preferredName = preferredName
            self.notes = notes
            self.channels = channels
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.givenName = try container.decodeNullableIfPresent(String.self, forKey: .givenName)
            self.familyName = try container.decodeNullableIfPresent(String.self, forKey: .familyName)
            self.companyName = try container.decodeNullableIfPresent(String.self, forKey: .companyName)
            self.preferredName = try container.decodeNullableIfPresent(String.self, forKey: .preferredName)
            self.notes = try container.decodeNullableIfPresent(String.self, forKey: .notes)
            self.channels = try container.decodeIfPresent([ContactCreateChannelsItem].self, forKey: .channels)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeNullableIfPresent(self.givenName, forKey: .givenName)
            try container.encodeNullableIfPresent(self.familyName, forKey: .familyName)
            try container.encodeNullableIfPresent(self.companyName, forKey: .companyName)
            try container.encodeNullableIfPresent(self.preferredName, forKey: .preferredName)
            try container.encodeNullableIfPresent(self.notes, forKey: .notes)
            try container.encodeIfPresent(self.channels, forKey: .channels)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case givenName
            case familyName
            case companyName
            case preferredName
            case notes
            case channels
        }
    }
}