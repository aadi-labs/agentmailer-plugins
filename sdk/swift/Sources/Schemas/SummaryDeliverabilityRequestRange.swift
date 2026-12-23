import Foundation

public enum SummaryDeliverabilityRequestRange: String, Codable, Hashable, CaseIterable, Sendable {
    case sevenD = "7d"
    case thirtyD = "30d"
    case ninetyD = "90d"
}