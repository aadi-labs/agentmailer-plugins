import Foundation

public enum InboxEmailOutboundFilterMode: String, Codable, Hashable, CaseIterable, Sendable {
    case whitelist
    case blacklist
}