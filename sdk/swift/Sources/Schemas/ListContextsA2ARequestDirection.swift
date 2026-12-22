import Foundation

public enum ListContextsA2ARequestDirection: String, Codable, Hashable, CaseIterable, Sendable {
    case inbound
    case outbound
    case both
}