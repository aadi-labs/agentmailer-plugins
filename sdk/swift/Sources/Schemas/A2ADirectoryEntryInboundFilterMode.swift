import Foundation

public enum A2ADirectoryEntryInboundFilterMode: String, Codable, Hashable, CaseIterable, Sendable {
    case whitelist
    case blacklist
}