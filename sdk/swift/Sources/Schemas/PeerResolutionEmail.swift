import Foundation

public struct PeerResolutionEmail: Codable, Hashable, Sendable {
    public let available: Bool
    public let reachable: Bool
    public let address: Nullable<String>
    public let reason: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        available: Bool,
        reachable: Bool,
        address: Nullable<String>,
        reason: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.available = available
        self.reachable = reachable
        self.address = address
        self.reason = reason
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.available = try container.decode(Bool.self, forKey: .available)
        self.reachable = try container.decode(Bool.self, forKey: .reachable)
        self.address = try container.decode(Nullable<String>.self, forKey: .address)
        self.reason = try container.decodeNullableIfPresent(String.self, forKey: .reason)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.available, forKey: .available)
        try container.encode(self.reachable, forKey: .reachable)
        try container.encode(self.address, forKey: .address)
        try container.encodeNullableIfPresent(self.reason, forKey: .reason)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case available
        case reachable
        case address
        case reason
    }
}