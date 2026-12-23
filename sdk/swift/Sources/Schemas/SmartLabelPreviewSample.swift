import Foundation

public struct SmartLabelPreviewSample: Codable, Hashable, Sendable {
    public let messageId: String
    public let threadId: String
    public let inboxId: String
    public let inboxAddress: String
    public let subject: String
    public let from: String
    public let snippet: String
    public let receivedAt: Date
    public let probability: Double
    public let confidencePercent: Int
    public let matched: Bool
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        messageId: String,
        threadId: String,
        inboxId: String,
        inboxAddress: String,
        subject: String,
        from: String,
        snippet: String,
        receivedAt: Date,
        probability: Double,
        confidencePercent: Int,
        matched: Bool,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.messageId = messageId
        self.threadId = threadId
        self.inboxId = inboxId
        self.inboxAddress = inboxAddress
        self.subject = subject
        self.from = from
        self.snippet = snippet
        self.receivedAt = receivedAt
        self.probability = probability
        self.confidencePercent = confidencePercent
        self.matched = matched
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.messageId = try container.decode(String.self, forKey: .messageId)
        self.threadId = try container.decode(String.self, forKey: .threadId)
        self.inboxId = try container.decode(String.self, forKey: .inboxId)
        self.inboxAddress = try container.decode(String.self, forKey: .inboxAddress)
        self.subject = try container.decode(String.self, forKey: .subject)
        self.from = try container.decode(String.self, forKey: .from)
        self.snippet = try container.decode(String.self, forKey: .snippet)
        self.receivedAt = try container.decode(Date.self, forKey: .receivedAt)
        self.probability = try container.decode(Double.self, forKey: .probability)
        self.confidencePercent = try container.decode(Int.self, forKey: .confidencePercent)
        self.matched = try container.decode(Bool.self, forKey: .matched)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.messageId, forKey: .messageId)
        try container.encode(self.threadId, forKey: .threadId)
        try container.encode(self.inboxId, forKey: .inboxId)
        try container.encode(self.inboxAddress, forKey: .inboxAddress)
        try container.encode(self.subject, forKey: .subject)
        try container.encode(self.from, forKey: .from)
        try container.encode(self.snippet, forKey: .snippet)
        try container.encode(self.receivedAt, forKey: .receivedAt)
        try container.encode(self.probability, forKey: .probability)
        try container.encode(self.confidencePercent, forKey: .confidencePercent)
        try container.encode(self.matched, forKey: .matched)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case messageId
        case threadId
        case inboxId
        case inboxAddress
        case subject
        case from
        case snippet
        case receivedAt
        case probability
        case confidencePercent
        case matched
    }
}