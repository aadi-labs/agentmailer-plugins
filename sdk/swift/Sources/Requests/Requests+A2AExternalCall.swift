import Foundation

extension Requests {
    public struct A2AExternalCall: Codable, Hashable, Sendable {
        public let targetCardUrl: String
        public let message: A2AExternalCallMessage
        public let contextId: String?
        public let metadata: [String: Nullable<A2AExternalCallSchema0>]?
        public let remoteAuthorization: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            targetCardUrl: String,
            message: A2AExternalCallMessage,
            contextId: String? = nil,
            metadata: [String: Nullable<A2AExternalCallSchema0>]? = nil,
            remoteAuthorization: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.targetCardUrl = targetCardUrl
            self.message = message
            self.contextId = contextId
            self.metadata = metadata
            self.remoteAuthorization = remoteAuthorization
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.targetCardUrl = try container.decode(String.self, forKey: .targetCardUrl)
            self.message = try container.decode(A2AExternalCallMessage.self, forKey: .message)
            self.contextId = try container.decodeIfPresent(String.self, forKey: .contextId)
            self.metadata = try container.decodeIfPresent([String: Nullable<A2AExternalCallSchema0>].self, forKey: .metadata)
            self.remoteAuthorization = try container.decodeIfPresent(String.self, forKey: .remoteAuthorization)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.targetCardUrl, forKey: .targetCardUrl)
            try container.encode(self.message, forKey: .message)
            try container.encodeIfPresent(self.contextId, forKey: .contextId)
            try container.encodeIfPresent(self.metadata, forKey: .metadata)
            try container.encodeIfPresent(self.remoteAuthorization, forKey: .remoteAuthorization)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case targetCardUrl
            case message
            case contextId
            case metadata
            case remoteAuthorization
        }
    }
}