import Foundation

public struct WebhookTestResponse: Codable, Hashable, Sendable {
    public let deliveryId: String
    public let eventType: WebhookTestResponseEventType
    public let sentAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        deliveryId: String,
        eventType: WebhookTestResponseEventType,
        sentAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.deliveryId = deliveryId
        self.eventType = eventType
        self.sentAt = sentAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.deliveryId = try container.decode(String.self, forKey: .deliveryId)
        self.eventType = try container.decode(WebhookTestResponseEventType.self, forKey: .eventType)
        self.sentAt = try container.decode(Date.self, forKey: .sentAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.deliveryId, forKey: .deliveryId)
        try container.encode(self.eventType, forKey: .eventType)
        try container.encode(self.sentAt, forKey: .sentAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case deliveryId
        case eventType
        case sentAt
    }
}