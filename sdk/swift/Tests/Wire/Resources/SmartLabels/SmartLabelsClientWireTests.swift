import Foundation
import Testing
import AgentMailer

@Suite("SmartLabelsClient Wire Tests") struct SmartLabelsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "smartLabels": [
                    {
                      "id": "id",
                      "podId": "podId",
                      "inboxId": "inboxId",
                      "name": "name",
                      "labelName": "labelName",
                      "color": "color",
                      "prompt": "prompt",
                      "minConfidence": 1.1,
                      "enabled": true,
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListSmartLabelsResponse(
            smartLabels: [
                SmartLabel(
                    id: "id",
                    podId: "podId",
                    inboxId: Nullable<String>.value("inboxId"),
                    name: "name",
                    labelName: "labelName",
                    color: Nullable<String>.value("color"),
                    prompt: "prompt",
                    minConfidence: 1.1,
                    enabled: true,
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.smartLabels.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func list2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "smartLabels": [
                    {
                      "id": "id",
                      "podId": "podId",
                      "inboxId": "inboxId",
                      "name": "x",
                      "labelName": "x",
                      "color": "color",
                      "prompt": "alpha",
                      "minConfidence": 0.99,
                      "enabled": true,
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "id",
                      "podId": "podId",
                      "inboxId": "inboxId",
                      "name": "x",
                      "labelName": "x",
                      "color": "color",
                      "prompt": "alpha",
                      "minConfidence": 0.99,
                      "enabled": true,
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListSmartLabelsResponse(
            smartLabels: [
                SmartLabel(
                    id: "id",
                    podId: "podId",
                    inboxId: Nullable<String>.value("inboxId"),
                    name: "x",
                    labelName: "x",
                    color: Nullable<String>.value("color"),
                    prompt: "alpha",
                    minConfidence: 0.99,
                    enabled: true,
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                SmartLabel(
                    id: "id",
                    podId: "podId",
                    inboxId: Nullable<String>.value("inboxId"),
                    name: "x",
                    labelName: "x",
                    color: Nullable<String>.value("color"),
                    prompt: "alpha",
                    minConfidence: 0.99,
                    enabled: true,
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.smartLabels.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "smartLabel": {
                    "id": "id",
                    "podId": "podId",
                    "inboxId": "inboxId",
                    "name": "name",
                    "labelName": "labelName",
                    "color": "color",
                    "prompt": "prompt",
                    "minConfidence": 1.1,
                    "enabled": true,
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z"
                  }
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CreateSmartLabelsResponse(
            smartLabel: SmartLabel(
                id: "id",
                podId: "podId",
                inboxId: Nullable<String>.value("inboxId"),
                name: "name",
                labelName: "labelName",
                color: Nullable<String>.value("color"),
                prompt: "prompt",
                minConfidence: 1.1,
                enabled: true,
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.smartLabels.create(
            request: .init(
                name: "name",
                labelName: "labelName",
                prompt: "prompt"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func create2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "smartLabel": {
                    "id": "id",
                    "podId": "podId",
                    "inboxId": "inboxId",
                    "name": "x",
                    "labelName": "x",
                    "color": "color",
                    "prompt": "alpha",
                    "minConfidence": 0.99,
                    "enabled": true,
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z"
                  }
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CreateSmartLabelsResponse(
            smartLabel: SmartLabel(
                id: "id",
                podId: "podId",
                inboxId: Nullable<String>.value("inboxId"),
                name: "x",
                labelName: "x",
                color: Nullable<String>.value("color"),
                prompt: "alpha",
                minConfidence: 0.99,
                enabled: true,
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.smartLabels.create(
            request: .init(
                name: "x",
                labelName: "x",
                prompt: "alpha"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func preview1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "model": "model",
                  "minConfidence": 1.1,
                  "evaluatedCount": 1,
                  "matchedCount": 1,
                  "samples": [
                    {
                      "messageId": "messageId",
                      "threadId": "threadId",
                      "inboxId": "inboxId",
                      "inboxAddress": "inboxAddress",
                      "subject": "subject",
                      "from": "from",
                      "snippet": "snippet",
                      "receivedAt": "2024-01-15T09:30:00Z",
                      "probability": 1.1,
                      "confidencePercent": 1,
                      "matched": true
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PreviewSmartLabelResponse(
            model: "model",
            minConfidence: 1.1,
            evaluatedCount: 1,
            matchedCount: 1,
            samples: [
                SmartLabelPreviewSample(
                    messageId: "messageId",
                    threadId: "threadId",
                    inboxId: "inboxId",
                    inboxAddress: "inboxAddress",
                    subject: "subject",
                    from: "from",
                    snippet: "snippet",
                    receivedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    probability: 1.1,
                    confidencePercent: 1,
                    matched: true
                )
            ]
        )
        let response = try await client.smartLabels.preview(
            request: .init(prompt: "prompt"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func preview2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "model": "x",
                  "minConfidence": 0.99,
                  "evaluatedCount": 1,
                  "matchedCount": 1,
                  "samples": [
                    {
                      "messageId": "messageId",
                      "threadId": "threadId",
                      "inboxId": "inboxId",
                      "inboxAddress": "x",
                      "subject": "subject",
                      "from": "from",
                      "snippet": "snippet",
                      "receivedAt": "2024-01-15T09:30:00Z",
                      "probability": 1,
                      "confidencePercent": 100,
                      "matched": true
                    },
                    {
                      "messageId": "messageId",
                      "threadId": "threadId",
                      "inboxId": "inboxId",
                      "inboxAddress": "x",
                      "subject": "subject",
                      "from": "from",
                      "snippet": "snippet",
                      "receivedAt": "2024-01-15T09:30:00Z",
                      "probability": 1,
                      "confidencePercent": 100,
                      "matched": true
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PreviewSmartLabelResponse(
            model: "x",
            minConfidence: 0.99,
            evaluatedCount: 1,
            matchedCount: 1,
            samples: [
                SmartLabelPreviewSample(
                    messageId: "messageId",
                    threadId: "threadId",
                    inboxId: "inboxId",
                    inboxAddress: "x",
                    subject: "subject",
                    from: "from",
                    snippet: "snippet",
                    receivedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    probability: 1,
                    confidencePercent: 100,
                    matched: true
                ),
                SmartLabelPreviewSample(
                    messageId: "messageId",
                    threadId: "threadId",
                    inboxId: "inboxId",
                    inboxAddress: "x",
                    subject: "subject",
                    from: "from",
                    snippet: "snippet",
                    receivedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    probability: 1,
                    confidencePercent: 100,
                    matched: true
                )
            ]
        )
        let response = try await client.smartLabels.preview(
            request: .init(prompt: "alpha"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func get1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "smartLabel": {
                    "id": "id",
                    "podId": "podId",
                    "inboxId": "inboxId",
                    "name": "name",
                    "labelName": "labelName",
                    "color": "color",
                    "prompt": "prompt",
                    "minConfidence": 1.1,
                    "enabled": true,
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z"
                  }
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetSmartLabelsResponse(
            smartLabel: SmartLabel(
                id: "id",
                podId: "podId",
                inboxId: Nullable<String>.value("inboxId"),
                name: "name",
                labelName: "labelName",
                color: Nullable<String>.value("color"),
                prompt: "prompt",
                minConfidence: 1.1,
                enabled: true,
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.smartLabels.get(
            smartLabelId: "smartLabelId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func get2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "smartLabel": {
                    "id": "id",
                    "podId": "podId",
                    "inboxId": "inboxId",
                    "name": "x",
                    "labelName": "x",
                    "color": "color",
                    "prompt": "alpha",
                    "minConfidence": 0.99,
                    "enabled": true,
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z"
                  }
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetSmartLabelsResponse(
            smartLabel: SmartLabel(
                id: "id",
                podId: "podId",
                inboxId: Nullable<String>.value("inboxId"),
                name: "x",
                labelName: "x",
                color: Nullable<String>.value("color"),
                prompt: "alpha",
                minConfidence: 0.99,
                enabled: true,
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.smartLabels.get(
            smartLabelId: "smartLabelId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "smartLabel": {
                    "id": "id",
                    "podId": "podId",
                    "inboxId": "inboxId",
                    "name": "name",
                    "labelName": "labelName",
                    "color": "color",
                    "prompt": "prompt",
                    "minConfidence": 1.1,
                    "enabled": true,
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z"
                  }
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UpdateSmartLabelsResponse(
            smartLabel: SmartLabel(
                id: "id",
                podId: "podId",
                inboxId: Nullable<String>.value("inboxId"),
                name: "name",
                labelName: "labelName",
                color: Nullable<String>.value("color"),
                prompt: "prompt",
                minConfidence: 1.1,
                enabled: true,
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.smartLabels.update(
            smartLabelId: "smartLabelId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func update2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "smartLabel": {
                    "id": "id",
                    "podId": "podId",
                    "inboxId": "inboxId",
                    "name": "x",
                    "labelName": "x",
                    "color": "color",
                    "prompt": "alpha",
                    "minConfidence": 0.99,
                    "enabled": true,
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z"
                  }
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UpdateSmartLabelsResponse(
            smartLabel: SmartLabel(
                id: "id",
                podId: "podId",
                inboxId: Nullable<String>.value("inboxId"),
                name: "x",
                labelName: "x",
                color: Nullable<String>.value("color"),
                prompt: "alpha",
                minConfidence: 0.99,
                enabled: true,
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.smartLabels.update(
            smartLabelId: "smartLabelId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}