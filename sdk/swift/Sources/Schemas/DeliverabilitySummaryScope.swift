import Foundation

public enum DeliverabilitySummaryScope: String, Codable, Hashable, CaseIterable, Sendable {
    case organization
    case pod
    case inbox
}