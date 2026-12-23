import Foundation

extension Requests {
    public struct PreviewSmartLabelRequest: Codable, Hashable, Sendable {
        public let prompt: String
        public let minConfidence: Double?
        public let podId: String?
        public let inboxId: Nullable<String>?
        public let limit: Int?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            prompt: String,
            minConfidence: Double? = nil,
            podId: String? = nil,
            inboxId: Nullable<String>? = nil,
            limit: Int? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.prompt = prompt
            self.minConfidence = minConfidence
            self.podId = podId
            self.inboxId = inboxId
            self.limit = limit
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.prompt = try container.decode(String.self, forKey: .prompt)
            self.minConfidence = try container.decodeIfPresent(Double.self, forKey: .minConfidence)
            self.podId = try container.decodeIfPresent(String.self, forKey: .podId)
            self.inboxId = try container.decodeNullableIfPresent(String.self, forKey: .inboxId)
            self.limit = try container.decodeIfPresent(Int.self, forKey: .limit)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.prompt, forKey: .prompt)
            try container.encodeIfPresent(self.minConfidence, forKey: .minConfidence)
            try container.encodeIfPresent(self.podId, forKey: .podId)
            try container.encodeNullableIfPresent(self.inboxId, forKey: .inboxId)
            try container.encodeIfPresent(self.limit, forKey: .limit)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case prompt
            case minConfidence
            case podId
            case inboxId
            case limit
        }
    }
}