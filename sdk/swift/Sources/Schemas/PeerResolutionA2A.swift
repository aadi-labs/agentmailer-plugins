import Foundation

public struct PeerResolutionA2A: Codable, Hashable, Sendable {
    public let available: Bool
    public let reachable: Bool
    public let kind: Nullable<PeerResolutionA2AKind>
    public let handle: Nullable<String>
    public let cardUrl: Nullable<String>
    public let verifiedDomain: Nullable<String>
    public let reason: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        available: Bool,
        reachable: Bool,
        kind: Nullable<PeerResolutionA2AKind>,
        handle: Nullable<String>,
        cardUrl: Nullable<String>,
        verifiedDomain: Nullable<String>,
        reason: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.available = available
        self.reachable = reachable
        self.kind = kind
        self.handle = handle
        self.cardUrl = cardUrl
        self.verifiedDomain = verifiedDomain
        self.reason = reason
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.available = try container.decode(Bool.self, forKey: .available)
        self.reachable = try container.decode(Bool.self, forKey: .reachable)
        self.kind = try container.decode(Nullable<PeerResolutionA2AKind>.self, forKey: .kind)
        self.handle = try container.decode(Nullable<String>.self, forKey: .handle)
        self.cardUrl = try container.decode(Nullable<String>.self, forKey: .cardUrl)
        self.verifiedDomain = try container.decode(Nullable<String>.self, forKey: .verifiedDomain)
        self.reason = try container.decodeNullableIfPresent(String.self, forKey: .reason)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.available, forKey: .available)
        try container.encode(self.reachable, forKey: .reachable)
        try container.encode(self.kind, forKey: .kind)
        try container.encode(self.handle, forKey: .handle)
        try container.encode(self.cardUrl, forKey: .cardUrl)
        try container.encode(self.verifiedDomain, forKey: .verifiedDomain)
        try container.encodeNullableIfPresent(self.reason, forKey: .reason)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case available
        case reachable
        case kind
        case handle
        case cardUrl
        case verifiedDomain
        case reason
    }
}