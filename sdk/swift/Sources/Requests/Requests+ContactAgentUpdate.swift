import Foundation

extension Requests {
    public struct ContactAgentUpdate: Codable, Hashable, Sendable {
        public let givenName: Nullable<String>?
        public let familyName: Nullable<String>?
        public let companyName: Nullable<String>?
        public let preferredName: Nullable<String>?
        public let notes: Nullable<String>?
        public let addChannels: [ContactAgentUpdateAddChannelsItem]?
        public let removeChannelIds: [String]?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            givenName: Nullable<String>? = nil,
            familyName: Nullable<String>? = nil,
            companyName: Nullable<String>? = nil,
            preferredName: Nullable<String>? = nil,
            notes: Nullable<String>? = nil,
            addChannels: [ContactAgentUpdateAddChannelsItem]? = nil,
            removeChannelIds: [String]? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.givenName = givenName
            self.familyName = familyName
            self.companyName = companyName
            self.preferredName = preferredName
            self.notes = notes
            self.addChannels = addChannels
            self.removeChannelIds = removeChannelIds
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.givenName = try container.decodeNullableIfPresent(String.self, forKey: .givenName)
            self.familyName = try container.decodeNullableIfPresent(String.self, forKey: .familyName)
            self.companyName = try container.decodeNullableIfPresent(String.self, forKey: .companyName)
            self.preferredName = try container.decodeNullableIfPresent(String.self, forKey: .preferredName)
            self.notes = try container.decodeNullableIfPresent(String.self, forKey: .notes)
            self.addChannels = try container.decodeIfPresent([ContactAgentUpdateAddChannelsItem].self, forKey: .addChannels)
            self.removeChannelIds = try container.decodeIfPresent([String].self, forKey: .removeChannelIds)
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
            try container.encodeIfPresent(self.addChannels, forKey: .addChannels)
            try container.encodeIfPresent(self.removeChannelIds, forKey: .removeChannelIds)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case givenName
            case familyName
            case companyName
            case preferredName
            case notes
            case addChannels
            case removeChannelIds
        }
    }
}