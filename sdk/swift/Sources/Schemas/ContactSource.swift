import Foundation

public enum ContactSource: String, Codable, Hashable, CaseIterable, Sendable {
    case manual
    case inboundEmail = "inbound_email"
}