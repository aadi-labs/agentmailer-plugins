import Foundation

public enum InboxEmailInboundFilterMode: String, Codable, Hashable, CaseIterable, Sendable {
    case whitelist
    case blacklist
}