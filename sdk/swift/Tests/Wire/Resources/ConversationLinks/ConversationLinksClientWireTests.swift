import Foundation
import Testing
import AgentMailer

@Suite("ConversationLinksClient Wire Tests") struct ConversationLinksClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "links": [
                    {
                      "id": "id",
                      "organizationId": "organizationId",
                      "emailThreadId": "emailThreadId",
                      "a2aContextId": "a2aContextId",
                      "createdByIdentityId": "createdByIdentityId",
                      "createdByUserId": "createdByUserId",
                      "note": "note",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "thread": {
                        "id": "id",
                        "inboxId": "inboxId",
                        "subject": "subject",
                        "messageCount": 1,
                        "lastMessageAt": "2024-01-15T09:30:00Z"
                      },
                      "a2aContext": {
                        "id": "id",
                        "name": null,
                        "participantAHandle": "participantAHandle",
                        "participantBHandle": null,
                        "externalPeerName": null,
                        "activeTaskCount": 1,
                        "lastActivityAt": "2024-01-15T09:30:00Z"
                      }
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
        let expectedResponse = ListConversationLinksResponse(
            links: [
                ConversationLink(
                    id: "id",
                    organizationId: "organizationId",
                    emailThreadId: "emailThreadId",
                    a2AContextId: "a2aContextId",
                    createdByIdentityId: Nullable<String>.value("createdByIdentityId"),
                    createdByUserId: Nullable<String>.value("createdByUserId"),
                    note: Nullable<String>.value("note"),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    thread: Optional(ConversationLinkThread(
                        id: "id",
                        inboxId: "inboxId",
                        subject: "subject",
                        messageCount: 1,
                        lastMessageAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )),
                    a2AContext: Optional(ConversationLinkA2AContext(
                        id: "id",
                        name: .null,
                        participantAHandle: "participantAHandle",
                        participantBHandle: .null,
                        externalPeerName: .null,
                        activeTaskCount: 1,
                        lastActivityAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    ))
                )
            ]
        )
        let response = try await client.conversationLinks.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func list2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "links": [
                    {
                      "id": "id",
                      "organizationId": "organizationId",
                      "emailThreadId": "emailThreadId",
                      "a2aContextId": "a2aContextId",
                      "createdByIdentityId": "createdByIdentityId",
                      "createdByUserId": "createdByUserId",
                      "note": "note",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "thread": {
                        "id": "id",
                        "inboxId": "inboxId",
                        "subject": "subject",
                        "messageCount": 1,
                        "lastMessageAt": "2024-01-15T09:30:00Z"
                      },
                      "a2aContext": {
                        "id": "id",
                        "name": "name",
                        "participantAHandle": "participantAHandle",
                        "participantBHandle": "participantBHandle",
                        "externalPeerName": "externalPeerName",
                        "activeTaskCount": 1,
                        "lastActivityAt": "2024-01-15T09:30:00Z"
                      }
                    },
                    {
                      "id": "id",
                      "organizationId": "organizationId",
                      "emailThreadId": "emailThreadId",
                      "a2aContextId": "a2aContextId",
                      "createdByIdentityId": "createdByIdentityId",
                      "createdByUserId": "createdByUserId",
                      "note": "note",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "thread": {
                        "id": "id",
                        "inboxId": "inboxId",
                        "subject": "subject",
                        "messageCount": 1,
                        "lastMessageAt": "2024-01-15T09:30:00Z"
                      },
                      "a2aContext": {
                        "id": "id",
                        "name": "name",
                        "participantAHandle": "participantAHandle",
                        "participantBHandle": "participantBHandle",
                        "externalPeerName": "externalPeerName",
                        "activeTaskCount": 1,
                        "lastActivityAt": "2024-01-15T09:30:00Z"
                      }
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
        let expectedResponse = ListConversationLinksResponse(
            links: [
                ConversationLink(
                    id: "id",
                    organizationId: "organizationId",
                    emailThreadId: "emailThreadId",
                    a2AContextId: "a2aContextId",
                    createdByIdentityId: Nullable<String>.value("createdByIdentityId"),
                    createdByUserId: Nullable<String>.value("createdByUserId"),
                    note: Nullable<String>.value("note"),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    thread: Optional(ConversationLinkThread(
                        id: "id",
                        inboxId: "inboxId",
                        subject: "subject",
                        messageCount: 1,
                        lastMessageAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )),
                    a2AContext: Optional(ConversationLinkA2AContext(
                        id: "id",
                        name: Nullable<String>.value("name"),
                        participantAHandle: "participantAHandle",
                        participantBHandle: Nullable<String>.value("participantBHandle"),
                        externalPeerName: Nullable<String>.value("externalPeerName"),
                        activeTaskCount: 1,
                        lastActivityAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    ))
                ),
                ConversationLink(
                    id: "id",
                    organizationId: "organizationId",
                    emailThreadId: "emailThreadId",
                    a2AContextId: "a2aContextId",
                    createdByIdentityId: Nullable<String>.value("createdByIdentityId"),
                    createdByUserId: Nullable<String>.value("createdByUserId"),
                    note: Nullable<String>.value("note"),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    thread: Optional(ConversationLinkThread(
                        id: "id",
                        inboxId: "inboxId",
                        subject: "subject",
                        messageCount: 1,
                        lastMessageAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )),
                    a2AContext: Optional(ConversationLinkA2AContext(
                        id: "id",
                        name: Nullable<String>.value("name"),
                        participantAHandle: "participantAHandle",
                        participantBHandle: Nullable<String>.value("participantBHandle"),
                        externalPeerName: Nullable<String>.value("externalPeerName"),
                        activeTaskCount: 1,
                        lastActivityAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    ))
                )
            ]
        )
        let response = try await client.conversationLinks.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "link": {
                    "id": "id",
                    "organizationId": "organizationId",
                    "emailThreadId": "emailThreadId",
                    "a2aContextId": "a2aContextId",
                    "createdByIdentityId": "createdByIdentityId",
                    "createdByUserId": "createdByUserId",
                    "note": "note",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "thread": {
                      "id": "id",
                      "inboxId": "inboxId",
                      "subject": "subject",
                      "messageCount": 1,
                      "lastMessageAt": "2024-01-15T09:30:00Z"
                    },
                    "a2aContext": {
                      "id": "id",
                      "name": "name",
                      "participantAHandle": "participantAHandle",
                      "participantBHandle": "participantBHandle",
                      "externalPeerName": "externalPeerName",
                      "activeTaskCount": 1,
                      "lastActivityAt": "2024-01-15T09:30:00Z"
                    }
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
        let expectedResponse = CreateConversationLinksResponse(
            link: ConversationLink(
                id: "id",
                organizationId: "organizationId",
                emailThreadId: "emailThreadId",
                a2AContextId: "a2aContextId",
                createdByIdentityId: Nullable<String>.value("createdByIdentityId"),
                createdByUserId: Nullable<String>.value("createdByUserId"),
                note: Nullable<String>.value("note"),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                thread: Optional(ConversationLinkThread(
                    id: "id",
                    inboxId: "inboxId",
                    subject: "subject",
                    messageCount: 1,
                    lastMessageAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                a2AContext: Optional(ConversationLinkA2AContext(
                    id: "id",
                    name: Nullable<String>.value("name"),
                    participantAHandle: "participantAHandle",
                    participantBHandle: Nullable<String>.value("participantBHandle"),
                    externalPeerName: Nullable<String>.value("externalPeerName"),
                    activeTaskCount: 1,
                    lastActivityAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ))
            )
        )
        let response = try await client.conversationLinks.create(
            request: .init(
                emailThreadId: "emailThreadId",
                a2AContextId: "a2aContextId"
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
                  "link": {
                    "id": "id",
                    "organizationId": "organizationId",
                    "emailThreadId": "emailThreadId",
                    "a2aContextId": "a2aContextId",
                    "createdByIdentityId": "createdByIdentityId",
                    "createdByUserId": "createdByUserId",
                    "note": "note",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "thread": {
                      "id": "id",
                      "inboxId": "inboxId",
                      "subject": "subject",
                      "messageCount": 1,
                      "lastMessageAt": "2024-01-15T09:30:00Z"
                    },
                    "a2aContext": {
                      "id": "id",
                      "name": "name",
                      "participantAHandle": "participantAHandle",
                      "participantBHandle": "participantBHandle",
                      "externalPeerName": "externalPeerName",
                      "activeTaskCount": 1,
                      "lastActivityAt": "2024-01-15T09:30:00Z"
                    }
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
        let expectedResponse = CreateConversationLinksResponse(
            link: ConversationLink(
                id: "id",
                organizationId: "organizationId",
                emailThreadId: "emailThreadId",
                a2AContextId: "a2aContextId",
                createdByIdentityId: Nullable<String>.value("createdByIdentityId"),
                createdByUserId: Nullable<String>.value("createdByUserId"),
                note: Nullable<String>.value("note"),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                thread: Optional(ConversationLinkThread(
                    id: "id",
                    inboxId: "inboxId",
                    subject: "subject",
                    messageCount: 1,
                    lastMessageAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                a2AContext: Optional(ConversationLinkA2AContext(
                    id: "id",
                    name: Nullable<String>.value("name"),
                    participantAHandle: "participantAHandle",
                    participantBHandle: Nullable<String>.value("participantBHandle"),
                    externalPeerName: Nullable<String>.value("externalPeerName"),
                    activeTaskCount: 1,
                    lastActivityAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ))
            )
        )
        let response = try await client.conversationLinks.create(
            request: .init(
                emailThreadId: "emailThreadId",
                a2AContextId: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}