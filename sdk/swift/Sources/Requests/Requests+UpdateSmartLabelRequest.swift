import Foundation

extension Requests {
    public struct UpdateSmartLabelRequest: Codable, Hashable, Sendable {
        public let inboxId: Nullable<String>?
        public let name: String?
        public let labelName: String?
        public let color: Nullable<String>?
        public let prompt: String?
        public let minConfidence: Double?
        public let enabled: Bool?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            inboxId: Nullable<String>? = nil,
            name: String? = nil,
            labelName: String? = nil,
            color: Nullable<String>? = nil,
            prompt: String? = nil,
            minConfidence: Double? = nil,
            enabled: Bool? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.inboxId = inboxId
            self.name = name
            self.labelName = labelName
            self.color = color
            self.prompt = prompt
            self.minConfidence = minConfidence
            self.enabled = enabled
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.inboxId = try container.decodeNullableIfPresent(String.self, forKey: .inboxId)
            self.name = try container.decodeIfPresent(String.self, forKey: .name)
            self.labelName = try container.decodeIfPresent(String.self, forKey: .labelName)
            self.color = try container.decodeNullableIfPresent(String.self, forKey: .color)
            self.prompt = try container.decodeIfPresent(String.self, forKey: .prompt)
            self.minConfidence = try container.decodeIfPresent(Double.self, forKey: .minConfidence)
            self.enabled = try container.decodeIfPresent(Bool.self, forKey: .enabled)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeNullableIfPresent(self.inboxId, forKey: .inboxId)
            try container.encodeIfPresent(self.name, forKey: .name)
            try container.encodeIfPresent(self.labelName, forKey: .labelName)
            try container.encodeNullableIfPresent(self.color, forKey: .color)
            try container.encodeIfPresent(self.prompt, forKey: .prompt)
            try container.encodeIfPresent(self.minConfidence, forKey: .minConfidence)
            try container.encodeIfPresent(self.enabled, forKey: .enabled)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case inboxId
            case name
            case labelName
            case color
            case prompt
            case minConfidence
            case enabled
        }
    }
}