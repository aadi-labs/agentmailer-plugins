import Foundation

public struct DeliverabilityFailureItem: Codable, Hashable, Sendable {
    public let id: String
    public let messageId: String
    public let inboxId: String
    public let status: DeliverabilityFailureItemStatus
    public let recipientEmail: String
    public let recipientDomain: String
    public let bounceType: Nullable<String>
    public let bounceSubType: Nullable<String>
    public let smtpStatus: Nullable<String>
    public let diagnosticCode: Nullable<String>
    public let feedbackType: Nullable<String>
    public let occurredAt: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        messageId: String,
        inboxId: String,
        status: DeliverabilityFailureItemStatus,
        recipientEmail: String,
        recipientDomain: String,
        bounceType: Nullable<String>,
        bounceSubType: Nullable<String>,
        smtpStatus: Nullable<String>,
        diagnosticCode: Nullable<String>,
        feedbackType: Nullable<String>,
        occurredAt: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.messageId = messageId
        self.inboxId = inboxId
        self.status = status
        self.recipientEmail = recipientEmail
        self.recipientDomain = recipientDomain
        self.bounceType = bounceType
        self.bounceSubType = bounceSubType
        self.smtpStatus = smtpStatus
        self.diagnosticCode = diagnosticCode
        self.feedbackType = feedbackType
        self.occurredAt = occurredAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.messageId = try container.decode(String.self, forKey: .messageId)
        self.inboxId = try container.decode(String.self, forKey: .inboxId)
        self.status = try container.decode(DeliverabilityFailureItemStatus.self, forKey: .status)
        self.recipientEmail = try container.decode(String.self, forKey: .recipientEmail)
        self.recipientDomain = try container.decode(String.self, forKey: .recipientDomain)
        self.bounceType = try container.decode(Nullable<String>.self, forKey: .bounceType)
        self.bounceSubType = try container.decode(Nullable<String>.self, forKey: .bounceSubType)
        self.smtpStatus = try container.decode(Nullable<String>.self, forKey: .smtpStatus)
        self.diagnosticCode = try container.decode(Nullable<String>.self, forKey: .diagnosticCode)
        self.feedbackType = try container.decode(Nullable<String>.self, forKey: .feedbackType)
        self.occurredAt = try container.decode(String.self, forKey: .occurredAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.messageId, forKey: .messageId)
        try container.encode(self.inboxId, forKey: .inboxId)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.recipientEmail, forKey: .recipientEmail)
        try container.encode(self.recipientDomain, forKey: .recipientDomain)
        try container.encode(self.bounceType, forKey: .bounceType)
        try container.encode(self.bounceSubType, forKey: .bounceSubType)
        try container.encode(self.smtpStatus, forKey: .smtpStatus)
        try container.encode(self.diagnosticCode, forKey: .diagnosticCode)
        try container.encode(self.feedbackType, forKey: .feedbackType)
        try container.encode(self.occurredAt, forKey: .occurredAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case messageId
        case inboxId
        case status
        case recipientEmail
        case recipientDomain
        case bounceType
        case bounceSubType
        case smtpStatus
        case diagnosticCode
        case feedbackType
        case occurredAt
    }
}