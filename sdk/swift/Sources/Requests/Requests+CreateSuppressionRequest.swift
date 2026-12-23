import Foundation

extension Requests {
    public struct CreateSuppressionRequest: Codable, Hashable, Sendable {
        public let email: String
        public let reason: CreateSuppressionRequestReason?
        public let note: String?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            email: String,
            reason: CreateSuppressionRequestReason? = nil,
            note: String? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.email = email
            self.reason = reason
            self.note = note
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.email = try container.decode(String.self, forKey: .email)
            self.reason = try container.decodeIfPresent(CreateSuppressionRequestReason.self, forKey: .reason)
            self.note = try container.decodeIfPresent(String.self, forKey: .note)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.email, forKey: .email)
            try container.encodeIfPresent(self.reason, forKey: .reason)
            try container.encodeIfPresent(self.note, forKey: .note)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case email
            case reason
            case note
        }
    }
}