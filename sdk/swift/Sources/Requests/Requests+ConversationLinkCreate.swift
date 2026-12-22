import Foundation

extension Requests {
    public struct ConversationLinkCreate: Codable, Hashable, Sendable {
        public let emailThreadId: String
        public let a2AContextId: String
        public let note: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            emailThreadId: String,
            a2AContextId: String,
            note: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.emailThreadId = emailThreadId
            self.a2AContextId = a2AContextId
            self.note = note
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.emailThreadId = try container.decode(String.self, forKey: .emailThreadId)
            self.a2AContextId = try container.decode(String.self, forKey: .a2AContextId)
            self.note = try container.decodeIfPresent(String.self, forKey: .note)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.emailThreadId, forKey: .emailThreadId)
            try container.encode(self.a2AContextId, forKey: .a2AContextId)
            try container.encodeIfPresent(self.note, forKey: .note)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case emailThreadId
            case a2AContextId = "a2aContextId"
            case note
        }
    }
}