import Foundation

public indirect enum A2ATaskUpdateSchema0: Codable, Hashable, Sendable {
    case string(String)
    case double(Double)
    case bool(Bool)
    case nullableA2ATaskUpdateSchema0Array([Nullable<A2ATaskUpdateSchema0>])
    case stringToNullableA2ATaskUpdateSchema0Dictionary([String: Nullable<A2ATaskUpdateSchema0>])

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(String.self) {
            self = .string(value)
        } else if let value = try? container.decode(Double.self) {
            self = .double(value)
        } else if let value = try? container.decode(Bool.self) {
            self = .bool(value)
        } else if let value = try? container.decode([Nullable<A2ATaskUpdateSchema0>].self) {
            self = .nullableA2ATaskUpdateSchema0Array(value)
        } else if let value = try? container.decode([String: Nullable<A2ATaskUpdateSchema0>].self) {
            self = .stringToNullableA2ATaskUpdateSchema0Dictionary(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .string(let value):
            try container.encode(value)
        case .double(let value):
            try container.encode(value)
        case .bool(let value):
            try container.encode(value)
        case .nullableA2ATaskUpdateSchema0Array(let value):
            try container.encode(value)
        case .stringToNullableA2ATaskUpdateSchema0Dictionary(let value):
            try container.encode(value)
        }
    }
}