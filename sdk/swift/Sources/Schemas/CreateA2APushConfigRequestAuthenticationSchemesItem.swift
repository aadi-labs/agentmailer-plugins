import Foundation

public enum CreateA2APushConfigRequestAuthenticationSchemesItem: String, Codable, Hashable, CaseIterable, Sendable {
    case bearer = "Bearer"
    case basic = "Basic"
}