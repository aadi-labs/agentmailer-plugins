import Foundation

public struct SmartLabel: Codable, Hashable, Sendable {
    public let id: String
    public let podId: String
    public let inboxId: Nullable<String>
    public let name: String
    public let labelName: String
    public let color: Nullable<String>
    public let prompt: String
    public let minConfidence: Double
    public let enabled: Bool
    public let createdAt: Date
    public let updatedAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        podId: String,
        inboxId: Nullable<String>,
        name: String,
        labelName: String,
        color: Nullable<String>,
        prompt: String,
        minConfidence: Double,
        enabled: Bool,
        createdAt: Date,
        updatedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.podId = podId
        self.inboxId = inboxId
        self.name = name
        self.labelName = labelName
        self.color = color
        self.prompt = prompt
        self.minConfidence = minConfidence
        self.enabled = enabled
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.podId = try container.decode(String.self, forKey: .podId)
        self.inboxId = try container.decode(Nullable<String>.self, forKey: .inboxId)
        self.name = try container.decode(String.self, forKey: .name)
        self.labelName = try container.decode(String.self, forKey: .labelName)
        self.color = try container.decode(Nullable<String>.self, forKey: .color)
        self.prompt = try container.decode(String.self, forKey: .prompt)
        self.minConfidence = try container.decode(Double.self, forKey: .minConfidence)
        self.enabled = try container.decode(Bool.self, forKey: .enabled)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.podId, forKey: .podId)
        try container.encode(self.inboxId, forKey: .inboxId)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.labelName, forKey: .labelName)
        try container.encode(self.color, forKey: .color)
        try container.encode(self.prompt, forKey: .prompt)
        try container.encode(self.minConfidence, forKey: .minConfidence)
        try container.encode(self.enabled, forKey: .enabled)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case podId
        case inboxId
        case name
        case labelName
        case color
        case prompt
        case minConfidence
        case enabled
        case createdAt
        case updatedAt
    }
}