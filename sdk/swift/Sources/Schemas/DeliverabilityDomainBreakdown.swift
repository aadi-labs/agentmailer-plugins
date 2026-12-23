import Foundation

public struct DeliverabilityDomainBreakdown: Codable, Hashable, Sendable {
    public let domain: String
    public let totalEvents: Int
    public let delivered: Int
    public let bounced: Int
    public let hardBounced: Int
    public let softBounced: Int
    public let complained: Int
    public let rejected: Int
    public let deliveryRate: Double
    public let bounceRate: Double
    public let topDiagnosticCode: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        domain: String,
        totalEvents: Int,
        delivered: Int,
        bounced: Int,
        hardBounced: Int,
        softBounced: Int,
        complained: Int,
        rejected: Int,
        deliveryRate: Double,
        bounceRate: Double,
        topDiagnosticCode: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.domain = domain
        self.totalEvents = totalEvents
        self.delivered = delivered
        self.bounced = bounced
        self.hardBounced = hardBounced
        self.softBounced = softBounced
        self.complained = complained
        self.rejected = rejected
        self.deliveryRate = deliveryRate
        self.bounceRate = bounceRate
        self.topDiagnosticCode = topDiagnosticCode
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.domain = try container.decode(String.self, forKey: .domain)
        self.totalEvents = try container.decode(Int.self, forKey: .totalEvents)
        self.delivered = try container.decode(Int.self, forKey: .delivered)
        self.bounced = try container.decode(Int.self, forKey: .bounced)
        self.hardBounced = try container.decode(Int.self, forKey: .hardBounced)
        self.softBounced = try container.decode(Int.self, forKey: .softBounced)
        self.complained = try container.decode(Int.self, forKey: .complained)
        self.rejected = try container.decode(Int.self, forKey: .rejected)
        self.deliveryRate = try container.decode(Double.self, forKey: .deliveryRate)
        self.bounceRate = try container.decode(Double.self, forKey: .bounceRate)
        self.topDiagnosticCode = try container.decode(Nullable<String>.self, forKey: .topDiagnosticCode)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.domain, forKey: .domain)
        try container.encode(self.totalEvents, forKey: .totalEvents)
        try container.encode(self.delivered, forKey: .delivered)
        try container.encode(self.bounced, forKey: .bounced)
        try container.encode(self.hardBounced, forKey: .hardBounced)
        try container.encode(self.softBounced, forKey: .softBounced)
        try container.encode(self.complained, forKey: .complained)
        try container.encode(self.rejected, forKey: .rejected)
        try container.encode(self.deliveryRate, forKey: .deliveryRate)
        try container.encode(self.bounceRate, forKey: .bounceRate)
        try container.encode(self.topDiagnosticCode, forKey: .topDiagnosticCode)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case domain
        case totalEvents
        case delivered
        case bounced
        case hardBounced
        case softBounced
        case complained
        case rejected
        case deliveryRate
        case bounceRate
        case topDiagnosticCode
    }
}