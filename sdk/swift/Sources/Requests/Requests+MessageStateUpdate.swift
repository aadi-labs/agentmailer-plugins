import Foundation

extension Requests {
    public struct MessageStateUpdate: Codable, Hashable, Sendable {
        public let isRead: Bool?
        public let isStarred: Bool?
        public let archived: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            isRead: Bool? = nil,
            isStarred: Bool? = nil,
            archived: Bool? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.isRead = isRead
            self.isStarred = isStarred
            self.archived = archived
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.isRead = try container.decodeIfPresent(Bool.self, forKey: .isRead)
            self.isStarred = try container.decodeIfPresent(Bool.self, forKey: .isStarred)
            self.archived = try container.decodeIfPresent(Bool.self, forKey: .archived)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.isRead, forKey: .isRead)
            try container.encodeIfPresent(self.isStarred, forKey: .isStarred)
            try container.encodeIfPresent(self.archived, forKey: .archived)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case isRead
            case isStarred
            case archived
        }
    }
}