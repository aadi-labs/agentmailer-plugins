import Foundation

public enum ListSuppressionsRequestReason: String, Codable, Hashable, CaseIterable, Sendable {
    case hardBounce = "hard_bounce"
    case complaint
    case manual
}