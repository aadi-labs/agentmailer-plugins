import Foundation

public struct PreviewSmartLabelResponse: Codable, Hashable, Sendable {
    public let model: String
    public let minConfidence: Double
    public let evaluatedCount: Int
    public let matchedCount: Int
    public let samples: [SmartLabelPreviewSample]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        model: String,
        minConfidence: Double,
        evaluatedCount: Int,
        matchedCount: Int,
        samples: [SmartLabelPreviewSample],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.model = model
        self.minConfidence = minConfidence
        self.evaluatedCount = evaluatedCount
        self.matchedCount = matchedCount
        self.samples = samples
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.model = try container.decode(String.self, forKey: .model)
        self.minConfidence = try container.decode(Double.self, forKey: .minConfidence)
        self.evaluatedCount = try container.decode(Int.self, forKey: .evaluatedCount)
        self.matchedCount = try container.decode(Int.self, forKey: .matchedCount)
        self.samples = try container.decode([SmartLabelPreviewSample].self, forKey: .samples)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.model, forKey: .model)
        try container.encode(self.minConfidence, forKey: .minConfidence)
        try container.encode(self.evaluatedCount, forKey: .evaluatedCount)
        try container.encode(self.matchedCount, forKey: .matchedCount)
        try container.encode(self.samples, forKey: .samples)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case model
        case minConfidence
        case evaluatedCount
        case matchedCount
        case samples
    }
}