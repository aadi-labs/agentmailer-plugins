import Foundation

public enum ContactReviewStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case unreviewed
    case confirmed
    case dismissed
}