import Foundation
import Testing
import AgentMailer

@Suite("SuppressionsClient Wire Tests") struct SuppressionsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "suppressions": [
                    {
                      "id": "id",
                      "organizationId": "organizationId",
                      "email": "email",
                      "reason": "hard_bounce",
                      "bounceSubType": "bounceSubType",
                      "diagnosticCode": "diagnosticCode",
                      "sourceMessageId": "sourceMessageId",
                      "sourceInboxId": "sourceInboxId",
                      "note": "note",
                      "createdAt": "createdAt",
                      "updatedAt": "updatedAt"
                    }
                  ],
                  "nextCursor": "nextCursor"
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListSuppressionsResponse(
            suppressions: [
                Suppression(
                    id: "id",
                    organizationId: "organizationId",
                    email: "email",
                    reason: SuppressionReason.hardBounce,
                    bounceSubType: Nullable<String>.value("bounceSubType"),
                    diagnosticCode: Nullable<String>.value("diagnosticCode"),
                    sourceMessageId: Nullable<String>.value("sourceMessageId"),
                    sourceInboxId: Nullable<String>.value("sourceInboxId"),
                    note: Nullable<String>.value("note"),
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            nextCursor: Optional("nextCursor")
        )
        let response = try await client.suppressions.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func list2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "suppressions": [
                    {
                      "id": "id",
                      "organizationId": "organizationId",
                      "email": "email",
                      "reason": "hard_bounce",
                      "bounceSubType": "bounceSubType",
                      "diagnosticCode": "diagnosticCode",
                      "sourceMessageId": "sourceMessageId",
                      "sourceInboxId": "sourceInboxId",
                      "note": "note",
                      "createdAt": "createdAt",
                      "updatedAt": "updatedAt"
                    },
                    {
                      "id": "id",
                      "organizationId": "organizationId",
                      "email": "email",
                      "reason": "hard_bounce",
                      "bounceSubType": "bounceSubType",
                      "diagnosticCode": "diagnosticCode",
                      "sourceMessageId": "sourceMessageId",
                      "sourceInboxId": "sourceInboxId",
                      "note": "note",
                      "createdAt": "createdAt",
                      "updatedAt": "updatedAt"
                    }
                  ],
                  "nextCursor": "nextCursor"
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListSuppressionsResponse(
            suppressions: [
                Suppression(
                    id: "id",
                    organizationId: "organizationId",
                    email: "email",
                    reason: SuppressionReason.hardBounce,
                    bounceSubType: Nullable<String>.value("bounceSubType"),
                    diagnosticCode: Nullable<String>.value("diagnosticCode"),
                    sourceMessageId: Nullable<String>.value("sourceMessageId"),
                    sourceInboxId: Nullable<String>.value("sourceInboxId"),
                    note: Nullable<String>.value("note"),
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                ),
                Suppression(
                    id: "id",
                    organizationId: "organizationId",
                    email: "email",
                    reason: SuppressionReason.hardBounce,
                    bounceSubType: Nullable<String>.value("bounceSubType"),
                    diagnosticCode: Nullable<String>.value("diagnosticCode"),
                    sourceMessageId: Nullable<String>.value("sourceMessageId"),
                    sourceInboxId: Nullable<String>.value("sourceInboxId"),
                    note: Nullable<String>.value("note"),
                    createdAt: "createdAt",
                    updatedAt: "updatedAt"
                )
            ],
            nextCursor: Optional("nextCursor")
        )
        let response = try await client.suppressions.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "suppression": {
                    "id": "id",
                    "organizationId": "organizationId",
                    "email": "email",
                    "reason": "hard_bounce",
                    "bounceSubType": "bounceSubType",
                    "diagnosticCode": "diagnosticCode",
                    "sourceMessageId": "sourceMessageId",
                    "sourceInboxId": "sourceInboxId",
                    "note": "note",
                    "createdAt": "createdAt",
                    "updatedAt": "updatedAt"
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
        let expectedResponse = CreateSuppressionsResponse(
            suppression: Suppression(
                id: "id",
                organizationId: "organizationId",
                email: "email",
                reason: SuppressionReason.hardBounce,
                bounceSubType: Nullable<String>.value("bounceSubType"),
                diagnosticCode: Nullable<String>.value("diagnosticCode"),
                sourceMessageId: Nullable<String>.value("sourceMessageId"),
                sourceInboxId: Nullable<String>.value("sourceInboxId"),
                note: Nullable<String>.value("note"),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            )
        )
        let response = try await client.suppressions.create(
            request: .init(email: "email"),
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
                  "suppression": {
                    "id": "id",
                    "organizationId": "organizationId",
                    "email": "email",
                    "reason": "hard_bounce",
                    "bounceSubType": "bounceSubType",
                    "diagnosticCode": "diagnosticCode",
                    "sourceMessageId": "sourceMessageId",
                    "sourceInboxId": "sourceInboxId",
                    "note": "note",
                    "createdAt": "createdAt",
                    "updatedAt": "updatedAt"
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
        let expectedResponse = CreateSuppressionsResponse(
            suppression: Suppression(
                id: "id",
                organizationId: "organizationId",
                email: "email",
                reason: SuppressionReason.hardBounce,
                bounceSubType: Nullable<String>.value("bounceSubType"),
                diagnosticCode: Nullable<String>.value("diagnosticCode"),
                sourceMessageId: Nullable<String>.value("sourceMessageId"),
                sourceInboxId: Nullable<String>.value("sourceInboxId"),
                note: Nullable<String>.value("note"),
                createdAt: "createdAt",
                updatedAt: "updatedAt"
            )
        )
        let response = try await client.suppressions.create(
            request: .init(email: "email"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}