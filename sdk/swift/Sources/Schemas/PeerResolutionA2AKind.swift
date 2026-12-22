import Foundation

public enum PeerResolutionA2AKind: String, Codable, Hashable, CaseIterable, Sendable {
    case `internal`
    case external
}