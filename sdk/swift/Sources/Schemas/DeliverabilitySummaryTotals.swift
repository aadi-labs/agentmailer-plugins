import Foundation

public struct DeliverabilitySummaryTotals: Codable, Hashable, Sendable {
    public let outboundSent: Int
    public let outboundDelivered: Int
    public let bounced: Int
    public let hardBounced: Int
    public let softBounced: Int
    public let complained: Int
    public let rejected: Int
    /// Active suppressions (org-wide)
    public let suppressedCount: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        outboundSent: Int,
        outboundDelivered: Int,
        bounced: Int,
        hardBounced: Int,
        softBounced: Int,
        complained: Int,
        rejected: Int,
        suppressedCount: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.outboundSent = outboundSent
        self.outboundDelivered = outboundDelivered
        self.bounced = bounced
        self.hardBounced = hardBounced
        self.softBounced = softBounced
        self.complained = complained
        self.rejected = rejected
        self.suppressedCount = suppressedCount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.outboundSent = try container.decode(Int.self, forKey: .outboundSent)
        self.outboundDelivered = try container.decode(Int.self, forKey: .outboundDelivered)
        self.bounced = try container.decode(Int.self, forKey: .bounced)
        self.hardBounced = try container.decode(Int.self, forKey: .hardBounced)
        self.softBounced = try container.decode(Int.self, forKey: .softBounced)
        self.complained = try container.decode(Int.self, forKey: .complained)
        self.rejected = try container.decode(Int.self, forKey: .rejected)
        self.suppressedCount = try container.decode(Int.self, forKey: .suppressedCount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.outboundSent, forKey: .outboundSent)
        try container.encode(self.outboundDelivered, forKey: .outboundDelivered)
        try container.encode(self.bounced, forKey: .bounced)
        try container.encode(self.hardBounced, forKey: .hardBounced)
        try container.encode(self.softBounced, forKey: .softBounced)
        try container.encode(self.complained, forKey: .complained)
        try container.encode(self.rejected, forKey: .rejected)
        try container.encode(self.suppressedCount, forKey: .suppressedCount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case outboundSent
        case outboundDelivered
        case bounced
        case hardBounced
        case softBounced
        case complained
        case rejected
        case suppressedCount
    }
}