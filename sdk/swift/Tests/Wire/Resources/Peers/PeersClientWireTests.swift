import Foundation
import Testing
import AgentMailer

@Suite("PeersClient Wire Tests") struct PeersClientWireTests {
    @Test func resolve1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "preferredChannel": "a2a",
                  "a2a": {
                    "available": true,
                    "reachable": true,
                    "kind": "internal",
                    "handle": "handle",
                    "cardUrl": "cardUrl",
                    "verifiedDomain": "verifiedDomain",
                    "reason": "reason"
                  },
                  "email": {
                    "available": true,
                    "reachable": true,
                    "address": "address",
                    "reason": "reason"
                  },
                  "contact": {
                    "id": "id",
                    "organizationId": "organizationId",
                    "givenName": "givenName",
                    "familyName": "familyName",
                    "companyName": "companyName",
                    "preferredName": "preferredName",
                    "notes": "notes",
                    "reviewStatus": "unreviewed",
                    "source": "manual",
                    "channels": [
                      {
                        "id": "id",
                        "contactId": "contactId",
                        "kind": "email",
                        "value": "value",
                        "label": null,
                        "isPrimary": true,
                        "createdAt": "2024-01-15T09:30:00Z",
                        "updatedAt": "2024-01-15T09:30:00Z"
                      }
                    ],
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
        let expectedResponse = PeerResolution(
            preferredChannel: PeerResolutionPreferredChannel.a2A,
            a2A: Nullable<PeerResolutionA2A>.value(PeerResolutionA2A(
                available: true,
                reachable: true,
                kind: Nullable<PeerResolutionA2AKind>.value(PeerResolutionA2AKind.internal),
                handle: Nullable<String>.value("handle"),
                cardUrl: Nullable<String>.value("cardUrl"),
                verifiedDomain: Nullable<String>.value("verifiedDomain"),
                reason: Optional(Nullable<String>.value("reason"))
            )),
            email: Nullable<PeerResolutionEmail>.value(PeerResolutionEmail(
                available: true,
                reachable: true,
                address: Nullable<String>.value("address"),
                reason: Optional(Nullable<String>.value("reason"))
            )),
            contact: Nullable<PeerResolutionContact>.value(PeerResolutionContact(
                id: "id",
                organizationId: "organizationId",
                givenName: Nullable<String>.value("givenName"),
                familyName: Nullable<String>.value("familyName"),
                companyName: Nullable<String>.value("companyName"),
                preferredName: Nullable<String>.value("preferredName"),
                notes: Nullable<String>.value("notes"),
                reviewStatus: PeerResolutionContactReviewStatus.unreviewed,
                source: PeerResolutionContactSource.manual,
                channels: [
                    PeerResolutionContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: PeerResolutionContactChannelsItemKind.email,
                        value: "value",
                        label: .null,
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )
                ],
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            ))
        )
        let response = try await client.peers.resolve(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func resolve2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "preferredChannel": "a2a",
                  "a2a": {
                    "available": true,
                    "reachable": true,
                    "kind": "internal",
                    "handle": "handle",
                    "cardUrl": "cardUrl",
                    "verifiedDomain": "verifiedDomain",
                    "reason": "reason"
                  },
                  "email": {
                    "available": true,
                    "reachable": true,
                    "address": "address",
                    "reason": "reason"
                  },
                  "contact": {
                    "id": "id",
                    "organizationId": "organizationId",
                    "givenName": "givenName",
                    "familyName": "familyName",
                    "companyName": "companyName",
                    "preferredName": "preferredName",
                    "notes": "notes",
                    "reviewStatus": "unreviewed",
                    "source": "manual",
                    "channels": [
                      {
                        "id": "id",
                        "contactId": "contactId",
                        "kind": "email",
                        "value": "value",
                        "label": "label",
                        "isPrimary": true,
                        "createdAt": "2024-01-15T09:30:00Z",
                        "updatedAt": "2024-01-15T09:30:00Z"
                      },
                      {
                        "id": "id",
                        "contactId": "contactId",
                        "kind": "email",
                        "value": "value",
                        "label": "label",
                        "isPrimary": true,
                        "createdAt": "2024-01-15T09:30:00Z",
                        "updatedAt": "2024-01-15T09:30:00Z"
                      }
                    ],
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
        let expectedResponse = PeerResolution(
            preferredChannel: PeerResolutionPreferredChannel.a2A,
            a2A: Nullable<PeerResolutionA2A>.value(PeerResolutionA2A(
                available: true,
                reachable: true,
                kind: Nullable<PeerResolutionA2AKind>.value(PeerResolutionA2AKind.internal),
                handle: Nullable<String>.value("handle"),
                cardUrl: Nullable<String>.value("cardUrl"),
                verifiedDomain: Nullable<String>.value("verifiedDomain"),
                reason: Optional(Nullable<String>.value("reason"))
            )),
            email: Nullable<PeerResolutionEmail>.value(PeerResolutionEmail(
                available: true,
                reachable: true,
                address: Nullable<String>.value("address"),
                reason: Optional(Nullable<String>.value("reason"))
            )),
            contact: Nullable<PeerResolutionContact>.value(PeerResolutionContact(
                id: "id",
                organizationId: "organizationId",
                givenName: Nullable<String>.value("givenName"),
                familyName: Nullable<String>.value("familyName"),
                companyName: Nullable<String>.value("companyName"),
                preferredName: Nullable<String>.value("preferredName"),
                notes: Nullable<String>.value("notes"),
                reviewStatus: PeerResolutionContactReviewStatus.unreviewed,
                source: PeerResolutionContactSource.manual,
                channels: [
                    PeerResolutionContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: PeerResolutionContactChannelsItemKind.email,
                        value: "value",
                        label: Nullable<String>.value("label"),
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    ),
                    PeerResolutionContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: PeerResolutionContactChannelsItemKind.email,
                        value: "value",
                        label: Nullable<String>.value("label"),
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )
                ],
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            ))
        )
        let response = try await client.peers.resolve(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }
}