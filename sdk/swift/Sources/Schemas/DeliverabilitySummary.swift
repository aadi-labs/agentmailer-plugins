import Foundation

public struct DeliverabilitySummary: Codable, Hashable, Sendable {
    public let scope: DeliverabilitySummaryScope
    public let range: DeliverabilitySummaryRange
    public let healthStatus: DeliverabilitySummaryHealthStatus
    public let rates: DeliverabilitySummaryRates
    public let totals: DeliverabilitySummaryTotals
    public let domains: [DeliverabilityDomainBreakdown]
    public let recentFailures: [DeliverabilityFailureItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        scope: DeliverabilitySummaryScope,
        range: DeliverabilitySummaryRange,
        healthStatus: DeliverabilitySummaryHealthStatus,
        rates: DeliverabilitySummaryRates,
        totals: DeliverabilitySummaryTotals,
        domains: [DeliverabilityDomainBreakdown],
        recentFailures: [DeliverabilityFailureItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.scope = scope
        self.range = range
        self.healthStatus = healthStatus
        self.rates = rates
        self.totals = totals
        self.domains = domains
        self.recentFailures = recentFailures
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.scope = try container.decode(DeliverabilitySummaryScope.self, forKey: .scope)
        self.range = try container.decode(DeliverabilitySummaryRange.self, forKey: .range)
        self.healthStatus = try container.decode(DeliverabilitySummaryHealthStatus.self, forKey: .healthStatus)
        self.rates = try container.decode(DeliverabilitySummaryRates.self, forKey: .rates)
        self.totals = try container.decode(DeliverabilitySummaryTotals.self, forKey: .totals)
        self.domains = try container.decode([DeliverabilityDomainBreakdown].self, forKey: .domains)
        self.recentFailures = try container.decode([DeliverabilityFailureItem].self, forKey: .recentFailures)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.scope, forKey: .scope)
        try container.encode(self.range, forKey: .range)
        try container.encode(self.healthStatus, forKey: .healthStatus)
        try container.encode(self.rates, forKey: .rates)
        try container.encode(self.totals, forKey: .totals)
        try container.encode(self.domains, forKey: .domains)
        try container.encode(self.recentFailures, forKey: .recentFailures)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case scope
        case range
        case healthStatus
        case rates
        case totals
        case domains
        case recentFailures
    }
}