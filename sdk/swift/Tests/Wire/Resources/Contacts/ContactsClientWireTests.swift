import Foundation
import Testing
import AgentMailer

@Suite("ContactsClient Wire Tests") struct ContactsClientWireTests {
    @Test func list1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "contacts": [
                    {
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
                  ],
                  "nextPageToken": "nextPageToken"
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListContactsResponse(
            contacts: [
                Contact(
                    id: "id",
                    organizationId: "organizationId",
                    givenName: Nullable<String>.value("givenName"),
                    familyName: Nullable<String>.value("familyName"),
                    companyName: Nullable<String>.value("companyName"),
                    preferredName: Nullable<String>.value("preferredName"),
                    notes: Nullable<String>.value("notes"),
                    reviewStatus: ContactReviewStatus.unreviewed,
                    source: ContactSource.manual,
                    channels: [
                        ContactChannelsItem(
                            id: "id",
                            contactId: "contactId",
                            kind: ContactChannelsItemKind.email,
                            value: "value",
                            label: .null,
                            isPrimary: true,
                            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ],
            nextPageToken: Optional("nextPageToken")
        )
        let response = try await client.contacts.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func list2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "contacts": [
                    {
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
                    },
                    {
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
                  ],
                  "nextPageToken": "nextPageToken"
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ListContactsResponse(
            contacts: [
                Contact(
                    id: "id",
                    organizationId: "organizationId",
                    givenName: Nullable<String>.value("givenName"),
                    familyName: Nullable<String>.value("familyName"),
                    companyName: Nullable<String>.value("companyName"),
                    preferredName: Nullable<String>.value("preferredName"),
                    notes: Nullable<String>.value("notes"),
                    reviewStatus: ContactReviewStatus.unreviewed,
                    source: ContactSource.manual,
                    channels: [
                        ContactChannelsItem(
                            id: "id",
                            contactId: "contactId",
                            kind: ContactChannelsItemKind.email,
                            value: "value",
                            label: Nullable<String>.value("label"),
                            isPrimary: true,
                            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                        ),
                        ContactChannelsItem(
                            id: "id",
                            contactId: "contactId",
                            kind: ContactChannelsItemKind.email,
                            value: "value",
                            label: Nullable<String>.value("label"),
                            isPrimary: true,
                            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                Contact(
                    id: "id",
                    organizationId: "organizationId",
                    givenName: Nullable<String>.value("givenName"),
                    familyName: Nullable<String>.value("familyName"),
                    companyName: Nullable<String>.value("companyName"),
                    preferredName: Nullable<String>.value("preferredName"),
                    notes: Nullable<String>.value("notes"),
                    reviewStatus: ContactReviewStatus.unreviewed,
                    source: ContactSource.manual,
                    channels: [
                        ContactChannelsItem(
                            id: "id",
                            contactId: "contactId",
                            kind: ContactChannelsItemKind.email,
                            value: "value",
                            label: Nullable<String>.value("label"),
                            isPrimary: true,
                            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                        ),
                        ContactChannelsItem(
                            id: "id",
                            contactId: "contactId",
                            kind: ContactChannelsItemKind.email,
                            value: "value",
                            label: Nullable<String>.value("label"),
                            isPrimary: true,
                            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ],
            nextPageToken: Optional("nextPageToken")
        )
        let response = try await client.contacts.list(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func create1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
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
        let expectedResponse = CreateContactsResponse(
            contact: Contact(
                id: "id",
                organizationId: "organizationId",
                givenName: Nullable<String>.value("givenName"),
                familyName: Nullable<String>.value("familyName"),
                companyName: Nullable<String>.value("companyName"),
                preferredName: Nullable<String>.value("preferredName"),
                notes: Nullable<String>.value("notes"),
                reviewStatus: ContactReviewStatus.unreviewed,
                source: ContactSource.manual,
                channels: [
                    ContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: ContactChannelsItemKind.email,
                        value: "value",
                        label: .null,
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )
                ],
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.contacts.create(
            request: .init(),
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
        let expectedResponse = CreateContactsResponse(
            contact: Contact(
                id: "id",
                organizationId: "organizationId",
                givenName: Nullable<String>.value("givenName"),
                familyName: Nullable<String>.value("familyName"),
                companyName: Nullable<String>.value("companyName"),
                preferredName: Nullable<String>.value("preferredName"),
                notes: Nullable<String>.value("notes"),
                reviewStatus: ContactReviewStatus.unreviewed,
                source: ContactSource.manual,
                channels: [
                    ContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: ContactChannelsItemKind.email,
                        value: "value",
                        label: Nullable<String>.value("label"),
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    ),
                    ContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: ContactChannelsItemKind.email,
                        value: "value",
                        label: Nullable<String>.value("label"),
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )
                ],
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.contacts.create(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func lookup1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "contacts": [
                    {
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
        let expectedResponse = LookupContactsResponse(
            contacts: [
                Contact(
                    id: "id",
                    organizationId: "organizationId",
                    givenName: Nullable<String>.value("givenName"),
                    familyName: Nullable<String>.value("familyName"),
                    companyName: Nullable<String>.value("companyName"),
                    preferredName: Nullable<String>.value("preferredName"),
                    notes: Nullable<String>.value("notes"),
                    reviewStatus: ContactReviewStatus.unreviewed,
                    source: ContactSource.manual,
                    channels: [
                        ContactChannelsItem(
                            id: "id",
                            contactId: "contactId",
                            kind: ContactChannelsItemKind.email,
                            value: "value",
                            label: .null,
                            isPrimary: true,
                            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.contacts.lookup(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func lookup2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "contacts": [
                    {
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
                    },
                    {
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
        let expectedResponse = LookupContactsResponse(
            contacts: [
                Contact(
                    id: "id",
                    organizationId: "organizationId",
                    givenName: Nullable<String>.value("givenName"),
                    familyName: Nullable<String>.value("familyName"),
                    companyName: Nullable<String>.value("companyName"),
                    preferredName: Nullable<String>.value("preferredName"),
                    notes: Nullable<String>.value("notes"),
                    reviewStatus: ContactReviewStatus.unreviewed,
                    source: ContactSource.manual,
                    channels: [
                        ContactChannelsItem(
                            id: "id",
                            contactId: "contactId",
                            kind: ContactChannelsItemKind.email,
                            value: "value",
                            label: Nullable<String>.value("label"),
                            isPrimary: true,
                            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                        ),
                        ContactChannelsItem(
                            id: "id",
                            contactId: "contactId",
                            kind: ContactChannelsItemKind.email,
                            value: "value",
                            label: Nullable<String>.value("label"),
                            isPrimary: true,
                            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                Contact(
                    id: "id",
                    organizationId: "organizationId",
                    givenName: Nullable<String>.value("givenName"),
                    familyName: Nullable<String>.value("familyName"),
                    companyName: Nullable<String>.value("companyName"),
                    preferredName: Nullable<String>.value("preferredName"),
                    notes: Nullable<String>.value("notes"),
                    reviewStatus: ContactReviewStatus.unreviewed,
                    source: ContactSource.manual,
                    channels: [
                        ContactChannelsItem(
                            id: "id",
                            contactId: "contactId",
                            kind: ContactChannelsItemKind.email,
                            value: "value",
                            label: Nullable<String>.value("label"),
                            isPrimary: true,
                            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                        ),
                        ContactChannelsItem(
                            id: "id",
                            contactId: "contactId",
                            kind: ContactChannelsItemKind.email,
                            value: "value",
                            label: Nullable<String>.value("label"),
                            isPrimary: true,
                            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.contacts.lookup(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func get1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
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
        let expectedResponse = GetContactsResponse(
            contact: Contact(
                id: "id",
                organizationId: "organizationId",
                givenName: Nullable<String>.value("givenName"),
                familyName: Nullable<String>.value("familyName"),
                companyName: Nullable<String>.value("companyName"),
                preferredName: Nullable<String>.value("preferredName"),
                notes: Nullable<String>.value("notes"),
                reviewStatus: ContactReviewStatus.unreviewed,
                source: ContactSource.manual,
                channels: [
                    ContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: ContactChannelsItemKind.email,
                        value: "value",
                        label: .null,
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )
                ],
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.contacts.get(
            contactId: "contactId",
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
        let expectedResponse = GetContactsResponse(
            contact: Contact(
                id: "id",
                organizationId: "organizationId",
                givenName: Nullable<String>.value("givenName"),
                familyName: Nullable<String>.value("familyName"),
                companyName: Nullable<String>.value("companyName"),
                preferredName: Nullable<String>.value("preferredName"),
                notes: Nullable<String>.value("notes"),
                reviewStatus: ContactReviewStatus.unreviewed,
                source: ContactSource.manual,
                channels: [
                    ContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: ContactChannelsItemKind.email,
                        value: "value",
                        label: Nullable<String>.value("label"),
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    ),
                    ContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: ContactChannelsItemKind.email,
                        value: "value",
                        label: Nullable<String>.value("label"),
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )
                ],
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.contacts.get(
            contactId: "contactId",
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
        let expectedResponse = UpdateContactsResponse(
            contact: Contact(
                id: "id",
                organizationId: "organizationId",
                givenName: Nullable<String>.value("givenName"),
                familyName: Nullable<String>.value("familyName"),
                companyName: Nullable<String>.value("companyName"),
                preferredName: Nullable<String>.value("preferredName"),
                notes: Nullable<String>.value("notes"),
                reviewStatus: ContactReviewStatus.unreviewed,
                source: ContactSource.manual,
                channels: [
                    ContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: ContactChannelsItemKind.email,
                        value: "value",
                        label: .null,
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )
                ],
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.contacts.update(
            contactId: "contactId",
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
        let expectedResponse = UpdateContactsResponse(
            contact: Contact(
                id: "id",
                organizationId: "organizationId",
                givenName: Nullable<String>.value("givenName"),
                familyName: Nullable<String>.value("familyName"),
                companyName: Nullable<String>.value("companyName"),
                preferredName: Nullable<String>.value("preferredName"),
                notes: Nullable<String>.value("notes"),
                reviewStatus: ContactReviewStatus.unreviewed,
                source: ContactSource.manual,
                channels: [
                    ContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: ContactChannelsItemKind.email,
                        value: "value",
                        label: Nullable<String>.value("label"),
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    ),
                    ContactChannelsItem(
                        id: "id",
                        contactId: "contactId",
                        kind: ContactChannelsItemKind.email,
                        value: "value",
                        label: Nullable<String>.value("label"),
                        isPrimary: true,
                        createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                        updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                    )
                ],
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.contacts.update(
            contactId: "contactId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}