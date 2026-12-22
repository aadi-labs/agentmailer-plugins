import Foundation

public enum A2AInvitationPreviewStatus: String, Codable, Hashable, CaseIterable, Sendable {
    case pending
    case accepted
    case revoked
    case expired
}