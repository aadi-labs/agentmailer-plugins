import Foundation

public enum PeerResolutionPreferredChannel: String, Codable, Hashable, CaseIterable, Sendable {
    case a2A = "a2a"
    case email
    case none
}