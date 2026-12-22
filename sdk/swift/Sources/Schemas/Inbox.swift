import Foundation

public struct Inbox: Codable, Hashable, Sendable {
    public let id: String
    public let podId: String
    public let address: String
    public let displayName: Nullable<String>
    public let clientId: Nullable<String>
    public let metadata: [String: InboxMetadataValue]
    public let status: InboxStatus
    public let signatureEnabled: Bool?
    public let signatureText: Nullable<String>?
    public let signatureHtml: Nullable<String>?
    public let emailInboundFilterMode: InboxEmailInboundFilterMode?
    public let emailOutboundFilterMode: InboxEmailOutboundFilterMode?
    public let createdAt: Date
    public let updatedAt: Date
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        podId: String,
        address: String,
        displayName: Nullable<String>,
        clientId: Nullable<String>,
        metadata: [String: InboxMetadataValue],
        status: InboxStatus,
        signatureEnabled: Bool? = nil,
        signatureText: Nullable<String>? = nil,
        signatureHtml: Nullable<String>? = nil,
        emailInboundFilterMode: InboxEmailInboundFilterMode? = nil,
        emailOutboundFilterMode: InboxEmailOutboundFilterMode? = nil,
        createdAt: Date,
        updatedAt: Date,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.podId = podId
        self.address = address
        self.displayName = displayName
        self.clientId = clientId
        self.metadata = metadata
        self.status = status
        self.signatureEnabled = signatureEnabled
        self.signatureText = signatureText
        self.signatureHtml = signatureHtml
        self.emailInboundFilterMode = emailInboundFilterMode
        self.emailOutboundFilterMode = emailOutboundFilterMode
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.podId = try container.decode(String.self, forKey: .podId)
        self.address = try container.decode(String.self, forKey: .address)
        self.displayName = try container.decode(Nullable<String>.self, forKey: .displayName)
        self.clientId = try container.decode(Nullable<String>.self, forKey: .clientId)
        self.metadata = try container.decode([String: InboxMetadataValue].self, forKey: .metadata)
        self.status = try container.decode(InboxStatus.self, forKey: .status)
        self.signatureEnabled = try container.decodeIfPresent(Bool.self, forKey: .signatureEnabled)
        self.signatureText = try container.decodeNullableIfPresent(String.self, forKey: .signatureText)
        self.signatureHtml = try container.decodeNullableIfPresent(String.self, forKey: .signatureHtml)
        self.emailInboundFilterMode = try container.decodeIfPresent(InboxEmailInboundFilterMode.self, forKey: .emailInboundFilterMode)
        self.emailOutboundFilterMode = try container.decodeIfPresent(InboxEmailOutboundFilterMode.self, forKey: .emailOutboundFilterMode)
        self.createdAt = try container.decode(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decode(Date.self, forKey: .updatedAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.podId, forKey: .podId)
        try container.encode(self.address, forKey: .address)
        try container.encode(self.displayName, forKey: .displayName)
        try container.encode(self.clientId, forKey: .clientId)
        try container.encode(self.metadata, forKey: .metadata)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.signatureEnabled, forKey: .signatureEnabled)
        try container.encodeNullableIfPresent(self.signatureText, forKey: .signatureText)
        try container.encodeNullableIfPresent(self.signatureHtml, forKey: .signatureHtml)
        try container.encodeIfPresent(self.emailInboundFilterMode, forKey: .emailInboundFilterMode)
        try container.encodeIfPresent(self.emailOutboundFilterMode, forKey: .emailOutboundFilterMode)
        try container.encode(self.createdAt, forKey: .createdAt)
        try container.encode(self.updatedAt, forKey: .updatedAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case podId
        case address
        case displayName
        case clientId
        case metadata
        case status
        case signatureEnabled
        case signatureText
        case signatureHtml
        case emailInboundFilterMode
        case emailOutboundFilterMode
        case createdAt
        case updatedAt
    }
}