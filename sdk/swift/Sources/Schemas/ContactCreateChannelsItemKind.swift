import Foundation

public enum ContactCreateChannelsItemKind: String, Codable, Hashable, CaseIterable, Sendable {
    case email
    case a2AHandle = "a2a_handle"
    case a2ACardUrl = "a2a_card_url"
}