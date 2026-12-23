import Foundation

public struct ListSmartLabelsResponse: Codable, Hashable, Sendable {
    public let smartLabels: [SmartLabel]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        smartLabels: [SmartLabel],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.smartLabels = smartLabels
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.smartLabels = try container.decode([SmartLabel].self, forKey: .smartLabels)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.smartLabels, forKey: .smartLabels)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case smartLabels
    }
}