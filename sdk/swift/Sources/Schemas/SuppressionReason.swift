import Foundation

public enum SuppressionReason: String, Codable, Hashable, CaseIterable, Sendable {
    case hardBounce = "hard_bounce"
    case complaint
    case manual
}