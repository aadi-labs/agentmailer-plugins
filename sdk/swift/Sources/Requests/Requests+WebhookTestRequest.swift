import Foundation

extension Requests {
    public struct WebhookTestRequest: Codable, Hashable, Sendable {
        public let eventType: WebhookTestRequestEventType?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            eventType: WebhookTestRequestEventType? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.eventType = eventType
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.eventType = try container.decodeIfPresent(WebhookTestRequestEventType.self, forKey: .eventType)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encodeIfPresent(self.eventType, forKey: .eventType)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case eventType
        }
    }
}