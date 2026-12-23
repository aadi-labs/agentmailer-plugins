import Foundation

public struct DeliverabilitySummaryRates: Codable, Hashable, Sendable {
    public let deliveryRate: Double
    public let bounceRate: Double
    public let complaintRate: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        deliveryRate: Double,
        bounceRate: Double,
        complaintRate: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.deliveryRate = deliveryRate
        self.bounceRate = bounceRate
        self.complaintRate = complaintRate
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.deliveryRate = try container.decode(Double.self, forKey: .deliveryRate)
        self.bounceRate = try container.decode(Double.self, forKey: .bounceRate)
        self.complaintRate = try container.decode(Double.self, forKey: .complaintRate)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.deliveryRate, forKey: .deliveryRate)
        try container.encode(self.bounceRate, forKey: .bounceRate)
        try container.encode(self.complaintRate, forKey: .complaintRate)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case deliveryRate
        case bounceRate
        case complaintRate
    }
}