import Foundation

public enum DeliverabilitySummaryHealthStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case healthy
    case warning
    case critical
}