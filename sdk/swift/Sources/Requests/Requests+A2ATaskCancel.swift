import Foundation

extension Requests {
    public struct A2ATaskCancel: Codable, Hashable, Sendable {
        public let remoteAuthorization: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            remoteAuthorization: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.remoteAuthorization = remoteAuthorization
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.remoteAuthorization = try container.decodeIfPresent(String.self, forKey: .remoteAuthorization)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.remoteAuthorization, forKey: .remoteAuthorization)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case remoteAuthorization
        }
    }
}