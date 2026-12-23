import Foundation

public struct UpdateSmartLabelsResponse: Codable, Hashable, Sendable {
    public let smartLabel: SmartLabel
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        smartLabel: SmartLabel,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.smartLabel = smartLabel
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.smartLabel = try container.decode(SmartLabel.self, forKey: .smartLabel)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.smartLabel, forKey: .smartLabel)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case smartLabel
    }
}