import Foundation

public enum ListMessagesRequestDirection: String, Codable, Hashable, CaseIterable, Sendable {
    case inbound
    case outbound
}