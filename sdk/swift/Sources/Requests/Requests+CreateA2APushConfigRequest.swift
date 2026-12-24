import Foundation

extension Requests {
    public struct CreateA2APushConfigRequest: Codable, Hashable, Sendable {
        public let id: String?
        public let url: String
        public let token: String?
        public let authentication: CreateA2APushConfigRequestAuthentication?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            id: String? = nil,
            url: String,
            token: String? = nil,
            authentication: CreateA2APushConfigRequestAuthentication? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.id = id
            self.url = url
            self.token = token
            self.authentication = authentication
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.id = try container.decodeIfPresent(String.self, forKey: .id)
            self.url = try container.decode(String.self, forKey: .url)
            self.token = try container.decodeIfPresent(String.self, forKey: .token)
            self.authentication = try container.decodeIfPresent(CreateA2APushConfigRequestAuthentication.self, forKey: .authentication)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.id, forKey: .id)
            try container.encode(self.url, forKey: .url)
            try container.encodeIfPresent(self.token, forKey: .token)
            try container.encodeIfPresent(self.authentication, forKey: .authentication)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case id
            case url
            case token
            case authentication
        }
    }
}