import Foundation

public enum ListThreadsRequestDirection: String, Codable, Hashable, CaseIterable, Sendable {
    case inbound
    case outbound
}