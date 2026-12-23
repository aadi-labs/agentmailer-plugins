import Foundation

public enum DeliverabilityFailureItemStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case bounced
    case complained
    case rejected
}