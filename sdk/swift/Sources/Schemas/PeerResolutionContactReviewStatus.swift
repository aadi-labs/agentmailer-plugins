import Foundation

public enum PeerResolutionContactReviewStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case unreviewed
    case confirmed
    case dismissed
}