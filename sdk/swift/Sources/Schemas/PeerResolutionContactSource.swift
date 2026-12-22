import Foundation

public enum PeerResolutionContactSource: String, Codable, Hashable, CaseIterable, Sendable {
    case manual
    case inboundEmail = "inbound_email"
}