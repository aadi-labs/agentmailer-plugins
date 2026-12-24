import Foundation

public struct A2APushConfig: Codable, Hashable, Sendable {
    public let id: String
    public let taskId: String
    public let url: String
    public let hasToken: Bool
    public let authSchemes: [A2APushConfigAuthSchemesItem]
    public let enabled: Bool
    public let consecutiveFailures: Int
    public let lastStatusCode: Nullable<Int>
    public let lastError: Nullable<String>
    public let lastDeliveredAt: Nullable<Date>
    public let createdAt: Date
    public let updatedAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        taskId: String,
        url: String,
        hasToken: Bool,
        authSchemes: [A2APushConfigAuthSchemesItem],
        enabled: Bool,
        consecutiveFailures: Int,
        lastStatusCode: Nullable<Int>,
        lastError: Nullable<String>,
        lastDeliveredAt: Nullable<Date>,
        createdAt: Date,
        updatedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.taskId = taskId
        self.url = url
        self.hasToken = hasToken
        self.authSchemes = authSchemes
        self.enabled = enabled
        self.consecutiveFailures = consecutiveFailures
        self.lastStatusCode = lastStatusCode
        self.lastError = lastError
        self.lastDeliveredAt = lastDeliveredAt
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.taskId = try container.decode(String.self, forKey: .taskId)
        self.url = try container.decode(String.self, forKey: .url)
        self.hasToken = try container.decode(Bool.self, forKey: .hasToken)
        self.authSchemes = try container.decode([A2APushConfigAuthSchemesItem].self, forKey: .authSchemes)
        self.enabled = try container.decode(Bool.self, forKey: .enabled)
        self.consecutiveFailures = try container.decode(Int.self, forKey: .consecutiveFailures)
        self.lastStatusCode = try container.decode(Nullable<Int>.self, forKey: .lastStatusCode)
        self.lastError = try container.decode(Nullable<String>.self, forKey: .lastError)
        self.lastDeliveredAt = try container.decode(Nullable<Date>.self, forKey: .lastDeliveredAt)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.taskId, forKey: .taskId)
        try container.encode(self.url, forKey: .url)
        try container.encode(self.hasToken, forKey: .hasToken)
        try container.encode(self.authSchemes, forKey: .authSchemes)
        try container.encode(self.enabled, forKey: .enabled)
        try container.encode(self.consecutiveFailures, forKey: .consecutiveFailures)
        try container.encode(self.lastStatusCode, forKey: .lastStatusCode)
        try container.encode(self.lastError, forKey: .lastError)
        try container.encode(self.lastDeliveredAt, forKey: .lastDeliveredAt)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case taskId
        case url
        case hasToken
        case authSchemes
        case enabled
        case consecutiveFailures
        case lastStatusCode
        case lastError
        case lastDeliveredAt
        case createdAt
        case updatedAt
    }
}