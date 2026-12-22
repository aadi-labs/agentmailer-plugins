import Foundation

public indirect enum A2AExternalCallSchema0: Codable, Hashable, Sendable {
    case string(String)
    case double(Double)
    case bool(Bool)
    case nullableA2AExternalCallSchema0Array([Nullable<A2AExternalCallSchema0>])
    case stringToNullableA2AExternalCallSchema0Dictionary([String: Nullable<A2AExternalCallSchema0>])

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(String.self) {
            self = .string(value)
        } else if let value = try? container.decode(Double.self) {
            self = .double(value)
        } else if let value = try? container.decode(Bool.self) {
            self = .bool(value)
        } else if let value = try? container.decode([Nullable<A2AExternalCallSchema0>].self) {
            self = .nullableA2AExternalCallSchema0Array(value)
        } else if let value = try? container.decode([String: Nullable<A2AExternalCallSchema0>].self) {
            self = .stringToNullableA2AExternalCallSchema0Dictionary(value)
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
        case .nullableA2AExternalCallSchema0Array(let value):
            try container.encode(value)
        case .stringToNullableA2AExternalCallSchema0Dictionary(let value):
            try container.encode(value)
        }
    }
}