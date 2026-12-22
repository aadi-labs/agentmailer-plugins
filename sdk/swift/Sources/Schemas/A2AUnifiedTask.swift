import Foundation

public struct A2AUnifiedTask: Codable, Hashable, Sendable {
    public let id: String
    public let contextId: String
    public let contextName: Nullable<String>?
    public let direction: A2AUnifiedTaskDirection
    public let requesterIdentityId: String
    public let requesterHandle: String
    public let workerIdentityId: Nullable<String>?
    public let workerHandle: Nullable<String>?
    public let externalTargetUrl: Nullable<String>?
    public let externalAgentName: Nullable<String>?
    public let externalTaskId: Nullable<String>?
    public let externalContextId: Nullable<String>?
    public let state: String
    public let statusUpdatedAt: Date
    public let createdAt: Date
    public let updatedAt: Date
    public let safetyFlagged: Bool
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        contextId: String,
        contextName: Nullable<String>? = nil,
        direction: A2AUnifiedTaskDirection,
        requesterIdentityId: String,
        requesterHandle: String,
        workerIdentityId: Nullable<String>? = nil,
        workerHandle: Nullable<String>? = nil,
        externalTargetUrl: Nullable<String>? = nil,
        externalAgentName: Nullable<String>? = nil,
        externalTaskId: Nullable<String>? = nil,
        externalContextId: Nullable<String>? = nil,
        state: String,
        statusUpdatedAt: Date,
        createdAt: Date,
        updatedAt: Date,
        safetyFlagged: Bool,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.contextId = contextId
        self.contextName = contextName
        self.direction = direction
        self.requesterIdentityId = requesterIdentityId
        self.requesterHandle = requesterHandle
        self.workerIdentityId = workerIdentityId
        self.workerHandle = workerHandle
        self.externalTargetUrl = externalTargetUrl
        self.externalAgentName = externalAgentName
        self.externalTaskId = externalTaskId
        self.externalContextId = externalContextId
        self.state = state
        self.statusUpdatedAt = statusUpdatedAt
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.safetyFlagged = safetyFlagged
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.contextId = try container.decode(String.self, forKey: .contextId)
        self.contextName = try container.decodeNullableIfPresent(String.self, forKey: .contextName)
        self.direction = try container.decode(A2AUnifiedTaskDirection.self, forKey: .direction)
        self.requesterIdentityId = try container.decode(String.self, forKey: .requesterIdentityId)
        self.requesterHandle = try container.decode(String.self, forKey: .requesterHandle)
        self.workerIdentityId = try container.decodeNullableIfPresent(String.self, forKey: .workerIdentityId)
        self.workerHandle = try container.decodeNullableIfPresent(String.self, forKey: .workerHandle)
        self.externalTargetUrl = try container.decodeNullableIfPresent(String.self, forKey: .externalTargetUrl)
        self.externalAgentName = try container.decodeNullableIfPresent(String.self, forKey: .externalAgentName)
        self.externalTaskId = try container.decodeNullableIfPresent(String.self, forKey: .externalTaskId)
        self.externalContextId = try container.decodeNullableIfPresent(String.self, forKey: .externalContextId)
        self.state = try container.decode(String.self, forKey: .state)
        self.statusUpdatedAt = try container.decode(Date.self, forKey: .statusUpdatedAt)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.safetyFlagged = try container.decode(Bool.self, forKey: .safetyFlagged)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.contextId, forKey: .contextId)
        try container.encodeNullableIfPresent(self.contextName, forKey: .contextName)
        try container.encode(self.direction, forKey: .direction)
        try container.encode(self.requesterIdentityId, forKey: .requesterIdentityId)
        try container.encode(self.requesterHandle, forKey: .requesterHandle)
        try container.encodeNullableIfPresent(self.workerIdentityId, forKey: .workerIdentityId)
        try container.encodeNullableIfPresent(self.workerHandle, forKey: .workerHandle)
        try container.encodeNullableIfPresent(self.externalTargetUrl, forKey: .externalTargetUrl)
        try container.encodeNullableIfPresent(self.externalAgentName, forKey: .externalAgentName)
        try container.encodeNullableIfPresent(self.externalTaskId, forKey: .externalTaskId)
        try container.encodeNullableIfPresent(self.externalContextId, forKey: .externalContextId)
        try container.encode(self.state, forKey: .state)
        try container.encode(self.statusUpdatedAt, forKey: .statusUpdatedAt)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
        try container.encode(self.safetyFlagged, forKey: .safetyFlagged)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case contextId
        case contextName
        case direction
        case requesterIdentityId
        case requesterHandle
        case workerIdentityId
        case workerHandle
        case externalTargetUrl
        case externalAgentName
        case externalTaskId
        case externalContextId
        case state
        case statusUpdatedAt
        case createdAt
        case updatedAt
        case safetyFlagged
    }
}