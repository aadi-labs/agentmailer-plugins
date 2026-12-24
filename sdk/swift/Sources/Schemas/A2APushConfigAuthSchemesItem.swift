import Foundation

public enum A2APushConfigAuthSchemesItem: String, Codable, Hashable, CaseIterable, Sendable {
    case bearer = "Bearer"
    case basic = "Basic"
}