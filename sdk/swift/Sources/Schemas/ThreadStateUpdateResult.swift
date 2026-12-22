import Foundation

public struct ThreadStateUpdateResult: Codable, Hashable, Sendable {
    public let thread: ThreadStateUpdateResultThread
    public let updatedCount: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        thread: ThreadStateUpdateResultThread,
        updatedCount: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.thread = thread
        self.updatedCount = updatedCount
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.thread = try container.decode(ThreadStateUpdateResultThread.self, forKey: .thread)
        self.updatedCount = try container.decode(Int.self, forKey: .updatedCount)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.thread, forKey: .thread)
        try container.encode(self.updatedCount, forKey: .updatedCount)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case thread
        case updatedCount
    }
}