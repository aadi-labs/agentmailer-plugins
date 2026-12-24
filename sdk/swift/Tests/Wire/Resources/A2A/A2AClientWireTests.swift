import Foundation
import Testing
import AgentMailer

@Suite("A2AClient Wire Tests") struct A2AClientWireTests {
    @Test func sendTask1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "key": "value"
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            "key": JSONValue.string("value")
        ]
        let response = try await client.a2A.sendTask(
            handle: "handle",
            request: .init(
                jsonrpc: .two0,
                id: .null,
                method: "method"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func sendTask2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "string": {
                    "key": "value"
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
        let expectedResponse = [
            "string": JSONValue.object(
                [
                    "key": JSONValue.string("value")
                ]
            )
        ]
        let response = try await client.a2A.sendTask(
            handle: "handle",
            request: .init(
                jsonrpc: .two0,
                id: .null,
                method: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAgentCard1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "name": "name",
                  "description": "description",
                  "supportedInterfaces": [
                    {
                      "url": "url",
                      "protocolBinding": "JSONRPC",
                      "protocolVersion": "1.0"
                    }
                  ],
                  "provider": {
                    "url": "url",
                    "organization": "organization"
                  },
                  "version": "version",
                  "documentationUrl": "documentationUrl",
                  "capabilities": {
                    "streaming": true,
                    "pushNotifications": true,
                    "extendedAgentCard": true
                  },
                  "securitySchemes": {
                    "key": "value"
                  },
                  "securityRequirements": [
                    {
                      "key": [
                        "value"
                      ]
                    }
                  ],
                  "defaultInputModes": [
                    "defaultInputModes"
                  ],
                  "defaultOutputModes": [
                    "defaultOutputModes"
                  ],
                  "skills": [
                    {
                      "id": "id",
                      "name": "name",
                      "description": "description",
                      "tags": [
                        "tags"
                      ],
                      "examples": [
                        "examples"
                      ],
                      "inputModes": [
                        "inputModes"
                      ],
                      "outputModes": [
                        "outputModes"
                      ]
                    }
                  ],
                  "verifiedDomain": {
                    "domain": "domain",
                    "verified": true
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
        let expectedResponse = A2AAgentCard(
            name: "name",
            description: "description",
            supportedInterfaces: [
                A2AAgentCardSupportedInterfacesItem(
                    url: "url",
                    protocolBinding: A2AAgentCardSupportedInterfacesItemProtocolBinding.jsonrpc,
                    protocolVersion: A2AAgentCardSupportedInterfacesItemProtocolVersion.one0
                )
            ],
            provider: A2AAgentCardProvider(
                url: "url",
                organization: "organization"
            ),
            version: "version",
            documentationUrl: "documentationUrl",
            capabilities: A2AAgentCardCapabilities(
                streaming: true,
                pushNotifications: true,
                extendedAgentCard: true
            ),
            securitySchemes: [
                "key": JSONValue.string("value")
            ],
            securityRequirements: [
                [
                    "key": [
                        "value"
                    ]
                ]
            ],
            defaultInputModes: [
                "defaultInputModes"
            ],
            defaultOutputModes: [
                "defaultOutputModes"
            ],
            skills: [
                A2AAgentCardSkillsItem(
                    id: "id",
                    name: "name",
                    description: "description",
                    tags: [
                        "tags"
                    ],
                    examples: Optional([
                        "examples"
                    ]),
                    inputModes: Optional([
                        "inputModes"
                    ]),
                    outputModes: Optional([
                        "outputModes"
                    ])
                )
            ],
            verifiedDomain: Optional(A2AAgentCardVerifiedDomain(
                domain: "domain",
                verified: true
            ))
        )
        let response = try await client.a2A.getAgentCard(
            handle: "handle",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getAgentCard2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "name": "name",
                  "description": "description",
                  "supportedInterfaces": [
                    {
                      "url": "url",
                      "protocolBinding": "JSONRPC",
                      "protocolVersion": "1.0"
                    },
                    {
                      "url": "url",
                      "protocolBinding": "JSONRPC",
                      "protocolVersion": "1.0"
                    }
                  ],
                  "provider": {
                    "url": "url",
                    "organization": "organization"
                  },
                  "version": "version",
                  "documentationUrl": "documentationUrl",
                  "capabilities": {
                    "streaming": true,
                    "pushNotifications": true,
                    "extendedAgentCard": true
                  },
                  "securitySchemes": {
                    "securitySchemes": {
                      "key": "value"
                    }
                  },
                  "securityRequirements": [
                    {
                      "securityRequirements": [
                        "securityRequirements",
                        "securityRequirements"
                      ]
                    },
                    {
                      "securityRequirements": [
                        "securityRequirements",
                        "securityRequirements"
                      ]
                    }
                  ],
                  "defaultInputModes": [
                    "defaultInputModes",
                    "defaultInputModes"
                  ],
                  "defaultOutputModes": [
                    "defaultOutputModes",
                    "defaultOutputModes"
                  ],
                  "skills": [
                    {
                      "id": "x",
                      "name": "x",
                      "description": "x",
                      "tags": [
                        "tags",
                        "tags"
                      ],
                      "examples": [
                        "examples",
                        "examples"
                      ],
                      "inputModes": [
                        "inputModes",
                        "inputModes"
                      ],
                      "outputModes": [
                        "outputModes",
                        "outputModes"
                      ]
                    },
                    {
                      "id": "x",
                      "name": "x",
                      "description": "x",
                      "tags": [
                        "tags",
                        "tags"
                      ],
                      "examples": [
                        "examples",
                        "examples"
                      ],
                      "inputModes": [
                        "inputModes",
                        "inputModes"
                      ],
                      "outputModes": [
                        "outputModes",
                        "outputModes"
                      ]
                    }
                  ],
                  "verifiedDomain": {
                    "domain": "domain",
                    "verified": true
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
        let expectedResponse = A2AAgentCard(
            name: "name",
            description: "description",
            supportedInterfaces: [
                A2AAgentCardSupportedInterfacesItem(
                    url: "url",
                    protocolBinding: A2AAgentCardSupportedInterfacesItemProtocolBinding.jsonrpc,
                    protocolVersion: A2AAgentCardSupportedInterfacesItemProtocolVersion.one0
                ),
                A2AAgentCardSupportedInterfacesItem(
                    url: "url",
                    protocolBinding: A2AAgentCardSupportedInterfacesItemProtocolBinding.jsonrpc,
                    protocolVersion: A2AAgentCardSupportedInterfacesItemProtocolVersion.one0
                )
            ],
            provider: A2AAgentCardProvider(
                url: "url",
                organization: "organization"
            ),
            version: "version",
            documentationUrl: "documentationUrl",
            capabilities: A2AAgentCardCapabilities(
                streaming: true,
                pushNotifications: true,
                extendedAgentCard: true
            ),
            securitySchemes: [
                "securitySchemes": JSONValue.object(
                    [
                        "key": JSONValue.string("value")
                    ]
                )
            ],
            securityRequirements: [
                [
                    "securityRequirements": [
                        "securityRequirements",
                        "securityRequirements"
                    ]
                ],
                [
                    "securityRequirements": [
                        "securityRequirements",
                        "securityRequirements"
                    ]
                ]
            ],
            defaultInputModes: [
                "defaultInputModes",
                "defaultInputModes"
            ],
            defaultOutputModes: [
                "defaultOutputModes",
                "defaultOutputModes"
            ],
            skills: [
                A2AAgentCardSkillsItem(
                    id: "x",
                    name: "x",
                    description: "x",
                    tags: [
                        "tags",
                        "tags"
                    ],
                    examples: Optional([
                        "examples",
                        "examples"
                    ]),
                    inputModes: Optional([
                        "inputModes",
                        "inputModes"
                    ]),
                    outputModes: Optional([
                        "outputModes",
                        "outputModes"
                    ])
                ),
                A2AAgentCardSkillsItem(
                    id: "x",
                    name: "x",
                    description: "x",
                    tags: [
                        "tags",
                        "tags"
                    ],
                    examples: Optional([
                        "examples",
                        "examples"
                    ]),
                    inputModes: Optional([
                        "inputModes",
                        "inputModes"
                    ]),
                    outputModes: Optional([
                        "outputModes",
                        "outputModes"
                    ])
                )
            ],
            verifiedDomain: Optional(A2AAgentCardVerifiedDomain(
                domain: "domain",
                verified: true
            ))
        )
        let response = try await client.a2A.getAgentCard(
            handle: "handle",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listTasks1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "tasks": [
                    {
                      "id": "id",
                      "contextId": "contextId",
                      "contextName": "contextName",
                      "direction": "inbound",
                      "requesterIdentityId": "requesterIdentityId",
                      "requesterHandle": "requesterHandle",
                      "workerIdentityId": "workerIdentityId",
                      "workerHandle": "workerHandle",
                      "externalTargetUrl": "externalTargetUrl",
                      "externalAgentName": "externalAgentName",
                      "externalTaskId": "externalTaskId",
                      "externalContextId": "externalContextId",
                      "state": "state",
                      "statusUpdatedAt": "2024-01-15T09:30:00Z",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "safetyFlagged": true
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
        let expectedResponse = ListTasksA2AResponse(
            tasks: [
                A2AUnifiedTask(
                    id: "id",
                    contextId: "contextId",
                    contextName: Optional(Nullable<String>.value("contextName")),
                    direction: A2AUnifiedTaskDirection.inbound,
                    requesterIdentityId: "requesterIdentityId",
                    requesterHandle: "requesterHandle",
                    workerIdentityId: Optional(Nullable<String>.value("workerIdentityId")),
                    workerHandle: Optional(Nullable<String>.value("workerHandle")),
                    externalTargetUrl: Optional(Nullable<String>.value("externalTargetUrl")),
                    externalAgentName: Optional(Nullable<String>.value("externalAgentName")),
                    externalTaskId: Optional(Nullable<String>.value("externalTaskId")),
                    externalContextId: Optional(Nullable<String>.value("externalContextId")),
                    state: "state",
                    statusUpdatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    safetyFlagged: true
                )
            ],
            nextPageToken: "nextPageToken"
        )
        let response = try await client.a2A.listTasks(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func listTasks2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "tasks": [
                    {
                      "id": "id",
                      "contextId": "contextId",
                      "contextName": "contextName",
                      "direction": "inbound",
                      "requesterIdentityId": "requesterIdentityId",
                      "requesterHandle": "requesterHandle",
                      "workerIdentityId": "workerIdentityId",
                      "workerHandle": "workerHandle",
                      "externalTargetUrl": "externalTargetUrl",
                      "externalAgentName": "externalAgentName",
                      "externalTaskId": "externalTaskId",
                      "externalContextId": "externalContextId",
                      "state": "state",
                      "statusUpdatedAt": "2024-01-15T09:30:00Z",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "safetyFlagged": true
                    },
                    {
                      "id": "id",
                      "contextId": "contextId",
                      "contextName": "contextName",
                      "direction": "inbound",
                      "requesterIdentityId": "requesterIdentityId",
                      "requesterHandle": "requesterHandle",
                      "workerIdentityId": "workerIdentityId",
                      "workerHandle": "workerHandle",
                      "externalTargetUrl": "externalTargetUrl",
                      "externalAgentName": "externalAgentName",
                      "externalTaskId": "externalTaskId",
                      "externalContextId": "externalContextId",
                      "state": "state",
                      "statusUpdatedAt": "2024-01-15T09:30:00Z",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "safetyFlagged": true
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
        let expectedResponse = ListTasksA2AResponse(
            tasks: [
                A2AUnifiedTask(
                    id: "id",
                    contextId: "contextId",
                    contextName: Optional(Nullable<String>.value("contextName")),
                    direction: A2AUnifiedTaskDirection.inbound,
                    requesterIdentityId: "requesterIdentityId",
                    requesterHandle: "requesterHandle",
                    workerIdentityId: Optional(Nullable<String>.value("workerIdentityId")),
                    workerHandle: Optional(Nullable<String>.value("workerHandle")),
                    externalTargetUrl: Optional(Nullable<String>.value("externalTargetUrl")),
                    externalAgentName: Optional(Nullable<String>.value("externalAgentName")),
                    externalTaskId: Optional(Nullable<String>.value("externalTaskId")),
                    externalContextId: Optional(Nullable<String>.value("externalContextId")),
                    state: "state",
                    statusUpdatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    safetyFlagged: true
                ),
                A2AUnifiedTask(
                    id: "id",
                    contextId: "contextId",
                    contextName: Optional(Nullable<String>.value("contextName")),
                    direction: A2AUnifiedTaskDirection.inbound,
                    requesterIdentityId: "requesterIdentityId",
                    requesterHandle: "requesterHandle",
                    workerIdentityId: Optional(Nullable<String>.value("workerIdentityId")),
                    workerHandle: Optional(Nullable<String>.value("workerHandle")),
                    externalTargetUrl: Optional(Nullable<String>.value("externalTargetUrl")),
                    externalAgentName: Optional(Nullable<String>.value("externalAgentName")),
                    externalTaskId: Optional(Nullable<String>.value("externalTaskId")),
                    externalContextId: Optional(Nullable<String>.value("externalContextId")),
                    state: "state",
                    statusUpdatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    safetyFlagged: true
                )
            ],
            nextPageToken: "nextPageToken"
        )
        let response = try await client.a2A.listTasks(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getTask1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "task": {
                    "id": "id",
                    "contextId": "contextId",
                    "contextName": "contextName",
                    "direction": "inbound",
                    "requesterIdentityId": "requesterIdentityId",
                    "requesterHandle": "requesterHandle",
                    "workerIdentityId": "workerIdentityId",
                    "workerHandle": "workerHandle",
                    "externalTargetUrl": "externalTargetUrl",
                    "externalAgentName": "externalAgentName",
                    "externalTaskId": "externalTaskId",
                    "externalContextId": "externalContextId",
                    "state": "state",
                    "statusUpdatedAt": "2024-01-15T09:30:00Z",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z",
                    "safetyFlagged": true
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
        let expectedResponse = GetTaskA2AResponse(
            task: A2AUnifiedTask(
                id: "id",
                contextId: "contextId",
                contextName: Optional(Nullable<String>.value("contextName")),
                direction: A2AUnifiedTaskDirection.inbound,
                requesterIdentityId: "requesterIdentityId",
                requesterHandle: "requesterHandle",
                workerIdentityId: Optional(Nullable<String>.value("workerIdentityId")),
                workerHandle: Optional(Nullable<String>.value("workerHandle")),
                externalTargetUrl: Optional(Nullable<String>.value("externalTargetUrl")),
                externalAgentName: Optional(Nullable<String>.value("externalAgentName")),
                externalTaskId: Optional(Nullable<String>.value("externalTaskId")),
                externalContextId: Optional(Nullable<String>.value("externalContextId")),
                state: "state",
                statusUpdatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                safetyFlagged: true
            )
        )
        let response = try await client.a2A.getTask(
            taskId: "taskId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getTask2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "task": {
                    "id": "id",
                    "contextId": "contextId",
                    "contextName": "contextName",
                    "direction": "inbound",
                    "requesterIdentityId": "requesterIdentityId",
                    "requesterHandle": "requesterHandle",
                    "workerIdentityId": "workerIdentityId",
                    "workerHandle": "workerHandle",
                    "externalTargetUrl": "externalTargetUrl",
                    "externalAgentName": "externalAgentName",
                    "externalTaskId": "externalTaskId",
                    "externalContextId": "externalContextId",
                    "state": "state",
                    "statusUpdatedAt": "2024-01-15T09:30:00Z",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z",
                    "safetyFlagged": true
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
        let expectedResponse = GetTaskA2AResponse(
            task: A2AUnifiedTask(
                id: "id",
                contextId: "contextId",
                contextName: Optional(Nullable<String>.value("contextName")),
                direction: A2AUnifiedTaskDirection.inbound,
                requesterIdentityId: "requesterIdentityId",
                requesterHandle: "requesterHandle",
                workerIdentityId: Optional(Nullable<String>.value("workerIdentityId")),
                workerHandle: Optional(Nullable<String>.value("workerHandle")),
                externalTargetUrl: Optional(Nullable<String>.value("externalTargetUrl")),
                externalAgentName: Optional(Nullable<String>.value("externalAgentName")),
                externalTaskId: Optional(Nullable<String>.value("externalTaskId")),
                externalContextId: Optional(Nullable<String>.value("externalContextId")),
                state: "state",
                statusUpdatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                safetyFlagged: true
            )
        )
        let response = try await client.a2A.getTask(
            taskId: "taskId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateTask1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "task": {
                    "id": "id",
                    "contextId": "contextId",
                    "status": {
                      "state": "TASK_STATE_SUBMITTED",
                      "timestamp": "2024-01-15T09:30:00Z",
                      "message": {
                        "messageId": "messageId",
                        "role": "ROLE_USER",
                        "parts": [
                          {}
                        ]
                      }
                    },
                    "artifacts": [
                      {
                        "artifactId": "artifactId",
                        "parts": [
                          {}
                        ]
                      }
                    ],
                    "history": [
                      {
                        "messageId": "messageId",
                        "role": "ROLE_USER",
                        "parts": [
                          {}
                        ]
                      }
                    ],
                    "metadata": {
                      "key": "value"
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
        let expectedResponse = UpdateTaskA2AResponse(
            task: A2ATask(
                id: "id",
                contextId: "contextId",
                status: A2ATaskStatus(
                    state: A2ATaskStatusState.taskStateSubmitted,
                    timestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    message: Optional(A2ATaskStatusMessage(
                        messageId: "messageId",
                        role: A2ATaskStatusMessageRole.roleUser,
                        parts: [
                            A2ATaskStatusMessagePartsItem(

                            )
                        ]
                    ))
                ),
                artifacts: Optional([
                    A2ATaskArtifactsItem(
                        artifactId: "artifactId",
                        parts: [
                            A2ATaskArtifactsItemPartsItem(

                            )
                        ]
                    )
                ]),
                history: Optional([
                    A2ATaskHistoryItem(
                        messageId: "messageId",
                        role: A2ATaskHistoryItemRole.roleUser,
                        parts: [
                            A2ATaskHistoryItemPartsItem(

                            )
                        ]
                    )
                ]),
                metadata: Optional([
                    "key": Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                        "value"
                    ))
                ])
            )
        )
        let response = try await client.a2A.updateTask(
            taskId: "taskId",
            request: .init(state: .taskStateSubmitted),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateTask2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "task": {
                    "id": "x",
                    "contextId": "x",
                    "status": {
                      "state": "TASK_STATE_SUBMITTED",
                      "timestamp": "2024-01-15T09:30:00Z",
                      "message": {
                        "messageId": "x",
                        "contextId": "x",
                        "taskId": "x",
                        "role": "ROLE_USER",
                        "parts": [
                          {
                            "text": "text",
                            "raw": "raw",
                            "url": "url",
                            "data": "data",
                            "metadata": {
                              "metadata": null
                            },
                            "filename": "x",
                            "mediaType": "x"
                          },
                          {
                            "text": "text",
                            "raw": "raw",
                            "url": "url",
                            "data": "data",
                            "metadata": {
                              "metadata": null
                            },
                            "filename": "x",
                            "mediaType": "x"
                          }
                        ],
                        "metadata": {
                          "metadata": "metadata"
                        },
                        "extensions": [
                          "extensions",
                          "extensions"
                        ],
                        "referenceTaskIds": [
                          "referenceTaskIds",
                          "referenceTaskIds"
                        ]
                      }
                    },
                    "artifacts": [
                      {
                        "artifactId": "x",
                        "name": "x",
                        "description": "description",
                        "parts": [
                          {
                            "text": "text",
                            "raw": "raw",
                            "url": "url",
                            "data": "data",
                            "metadata": {
                              "metadata": null
                            },
                            "filename": "x",
                            "mediaType": "x"
                          },
                          {
                            "text": "text",
                            "raw": "raw",
                            "url": "url",
                            "data": "data",
                            "metadata": {
                              "metadata": null
                            },
                            "filename": "x",
                            "mediaType": "x"
                          }
                        ],
                        "metadata": {
                          "metadata": "metadata"
                        },
                        "extensions": [
                          "extensions",
                          "extensions"
                        ]
                      },
                      {
                        "artifactId": "x",
                        "name": "x",
                        "description": "description",
                        "parts": [
                          {
                            "text": "text",
                            "raw": "raw",
                            "url": "url",
                            "data": "data",
                            "metadata": {
                              "metadata": null
                            },
                            "filename": "x",
                            "mediaType": "x"
                          },
                          {
                            "text": "text",
                            "raw": "raw",
                            "url": "url",
                            "data": "data",
                            "metadata": {
                              "metadata": null
                            },
                            "filename": "x",
                            "mediaType": "x"
                          }
                        ],
                        "metadata": {
                          "metadata": "metadata"
                        },
                        "extensions": [
                          "extensions",
                          "extensions"
                        ]
                      }
                    ],
                    "history": [
                      {
                        "messageId": "x",
                        "contextId": "x",
                        "taskId": "x",
                        "role": "ROLE_USER",
                        "parts": [
                          {
                            "text": "text",
                            "raw": "raw",
                            "url": "url",
                            "data": "data",
                            "metadata": {
                              "metadata": null
                            },
                            "filename": "x",
                            "mediaType": "x"
                          },
                          {
                            "text": "text",
                            "raw": "raw",
                            "url": "url",
                            "data": "data",
                            "metadata": {
                              "metadata": null
                            },
                            "filename": "x",
                            "mediaType": "x"
                          }
                        ],
                        "metadata": {
                          "metadata": "metadata"
                        },
                        "extensions": [
                          "extensions",
                          "extensions"
                        ],
                        "referenceTaskIds": [
                          "referenceTaskIds",
                          "referenceTaskIds"
                        ]
                      },
                      {
                        "messageId": "x",
                        "contextId": "x",
                        "taskId": "x",
                        "role": "ROLE_USER",
                        "parts": [
                          {
                            "text": "text",
                            "raw": "raw",
                            "url": "url",
                            "data": "data",
                            "metadata": {
                              "metadata": null
                            },
                            "filename": "x",
                            "mediaType": "x"
                          },
                          {
                            "text": "text",
                            "raw": "raw",
                            "url": "url",
                            "data": "data",
                            "metadata": {
                              "metadata": null
                            },
                            "filename": "x",
                            "mediaType": "x"
                          }
                        ],
                        "metadata": {
                          "metadata": "metadata"
                        },
                        "extensions": [
                          "extensions",
                          "extensions"
                        ],
                        "referenceTaskIds": [
                          "referenceTaskIds",
                          "referenceTaskIds"
                        ]
                      }
                    ],
                    "metadata": {
                      "metadata": "metadata"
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
        let expectedResponse = UpdateTaskA2AResponse(
            task: A2ATask(
                id: "x",
                contextId: "x",
                status: A2ATaskStatus(
                    state: A2ATaskStatusState.taskStateSubmitted,
                    timestamp: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    message: Optional(A2ATaskStatusMessage(
                        messageId: "x",
                        contextId: Optional("x"),
                        taskId: Optional("x"),
                        role: A2ATaskStatusMessageRole.roleUser,
                        parts: [
                            A2ATaskStatusMessagePartsItem(
                                text: Optional("text"),
                                raw: Optional("raw"),
                                url: Optional("url"),
                                data: Optional(Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                    "data"
                                ))),
                                metadata: Optional([
                                    "metadata": .null
                                ]),
                                filename: Optional("x"),
                                mediaType: Optional("x")
                            ),
                            A2ATaskStatusMessagePartsItem(
                                text: Optional("text"),
                                raw: Optional("raw"),
                                url: Optional("url"),
                                data: Optional(Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                    "data"
                                ))),
                                metadata: Optional([
                                    "metadata": .null
                                ]),
                                filename: Optional("x"),
                                mediaType: Optional("x")
                            )
                        ],
                        metadata: Optional([
                            "metadata": Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                "metadata"
                            ))
                        ]),
                        extensions: Optional([
                            "extensions",
                            "extensions"
                        ]),
                        referenceTaskIds: Optional([
                            "referenceTaskIds",
                            "referenceTaskIds"
                        ])
                    ))
                ),
                artifacts: Optional([
                    A2ATaskArtifactsItem(
                        artifactId: "x",
                        name: Optional("x"),
                        description: Optional("description"),
                        parts: [
                            A2ATaskArtifactsItemPartsItem(
                                text: Optional("text"),
                                raw: Optional("raw"),
                                url: Optional("url"),
                                data: Optional(Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                    "data"
                                ))),
                                metadata: Optional([
                                    "metadata": .null
                                ]),
                                filename: Optional("x"),
                                mediaType: Optional("x")
                            ),
                            A2ATaskArtifactsItemPartsItem(
                                text: Optional("text"),
                                raw: Optional("raw"),
                                url: Optional("url"),
                                data: Optional(Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                    "data"
                                ))),
                                metadata: Optional([
                                    "metadata": .null
                                ]),
                                filename: Optional("x"),
                                mediaType: Optional("x")
                            )
                        ],
                        metadata: Optional([
                            "metadata": Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                "metadata"
                            ))
                        ]),
                        extensions: Optional([
                            "extensions",
                            "extensions"
                        ])
                    ),
                    A2ATaskArtifactsItem(
                        artifactId: "x",
                        name: Optional("x"),
                        description: Optional("description"),
                        parts: [
                            A2ATaskArtifactsItemPartsItem(
                                text: Optional("text"),
                                raw: Optional("raw"),
                                url: Optional("url"),
                                data: Optional(Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                    "data"
                                ))),
                                metadata: Optional([
                                    "metadata": .null
                                ]),
                                filename: Optional("x"),
                                mediaType: Optional("x")
                            ),
                            A2ATaskArtifactsItemPartsItem(
                                text: Optional("text"),
                                raw: Optional("raw"),
                                url: Optional("url"),
                                data: Optional(Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                    "data"
                                ))),
                                metadata: Optional([
                                    "metadata": .null
                                ]),
                                filename: Optional("x"),
                                mediaType: Optional("x")
                            )
                        ],
                        metadata: Optional([
                            "metadata": Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                "metadata"
                            ))
                        ]),
                        extensions: Optional([
                            "extensions",
                            "extensions"
                        ])
                    )
                ]),
                history: Optional([
                    A2ATaskHistoryItem(
                        messageId: "x",
                        contextId: Optional("x"),
                        taskId: Optional("x"),
                        role: A2ATaskHistoryItemRole.roleUser,
                        parts: [
                            A2ATaskHistoryItemPartsItem(
                                text: Optional("text"),
                                raw: Optional("raw"),
                                url: Optional("url"),
                                data: Optional(Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                    "data"
                                ))),
                                metadata: Optional([
                                    "metadata": .null
                                ]),
                                filename: Optional("x"),
                                mediaType: Optional("x")
                            ),
                            A2ATaskHistoryItemPartsItem(
                                text: Optional("text"),
                                raw: Optional("raw"),
                                url: Optional("url"),
                                data: Optional(Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                    "data"
                                ))),
                                metadata: Optional([
                                    "metadata": .null
                                ]),
                                filename: Optional("x"),
                                mediaType: Optional("x")
                            )
                        ],
                        metadata: Optional([
                            "metadata": Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                "metadata"
                            ))
                        ]),
                        extensions: Optional([
                            "extensions",
                            "extensions"
                        ]),
                        referenceTaskIds: Optional([
                            "referenceTaskIds",
                            "referenceTaskIds"
                        ])
                    ),
                    A2ATaskHistoryItem(
                        messageId: "x",
                        contextId: Optional("x"),
                        taskId: Optional("x"),
                        role: A2ATaskHistoryItemRole.roleUser,
                        parts: [
                            A2ATaskHistoryItemPartsItem(
                                text: Optional("text"),
                                raw: Optional("raw"),
                                url: Optional("url"),
                                data: Optional(Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                    "data"
                                ))),
                                metadata: Optional([
                                    "metadata": .null
                                ]),
                                filename: Optional("x"),
                                mediaType: Optional("x")
                            ),
                            A2ATaskHistoryItemPartsItem(
                                text: Optional("text"),
                                raw: Optional("raw"),
                                url: Optional("url"),
                                data: Optional(Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                    "data"
                                ))),
                                metadata: Optional([
                                    "metadata": .null
                                ]),
                                filename: Optional("x"),
                                mediaType: Optional("x")
                            )
                        ],
                        metadata: Optional([
                            "metadata": Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                                "metadata"
                            ))
                        ]),
                        extensions: Optional([
                            "extensions",
                            "extensions"
                        ]),
                        referenceTaskIds: Optional([
                            "referenceTaskIds",
                            "referenceTaskIds"
                        ])
                    )
                ]),
                metadata: Optional([
                    "metadata": Nullable<A2ATaskSchema0>.value(A2ATaskSchema0.string(
                        "metadata"
                    ))
                ])
            )
        )
        let response = try await client.a2A.updateTask(
            taskId: "taskId",
            request: .init(state: .taskStateSubmitted),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func syncExternalTask1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "task": {
                    "id": "id",
                    "contextId": "contextId",
                    "contextName": "contextName",
                    "direction": "inbound",
                    "requesterIdentityId": "requesterIdentityId",
                    "requesterHandle": "requesterHandle",
                    "workerIdentityId": "workerIdentityId",
                    "workerHandle": "workerHandle",
                    "externalTargetUrl": "externalTargetUrl",
                    "externalAgentName": "externalAgentName",
                    "externalTaskId": "externalTaskId",
                    "externalContextId": "externalContextId",
                    "state": "state",
                    "statusUpdatedAt": "2024-01-15T09:30:00Z",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z",
                    "safetyFlagged": true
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
        let expectedResponse = SyncExternalTaskA2AResponse(
            task: A2AUnifiedTask(
                id: "id",
                contextId: "contextId",
                contextName: Optional(Nullable<String>.value("contextName")),
                direction: A2AUnifiedTaskDirection.inbound,
                requesterIdentityId: "requesterIdentityId",
                requesterHandle: "requesterHandle",
                workerIdentityId: Optional(Nullable<String>.value("workerIdentityId")),
                workerHandle: Optional(Nullable<String>.value("workerHandle")),
                externalTargetUrl: Optional(Nullable<String>.value("externalTargetUrl")),
                externalAgentName: Optional(Nullable<String>.value("externalAgentName")),
                externalTaskId: Optional(Nullable<String>.value("externalTaskId")),
                externalContextId: Optional(Nullable<String>.value("externalContextId")),
                state: "state",
                statusUpdatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                safetyFlagged: true
            )
        )
        let response = try await client.a2A.syncExternalTask(
            taskId: "taskId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func syncExternalTask2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "task": {
                    "id": "id",
                    "contextId": "contextId",
                    "contextName": "contextName",
                    "direction": "inbound",
                    "requesterIdentityId": "requesterIdentityId",
                    "requesterHandle": "requesterHandle",
                    "workerIdentityId": "workerIdentityId",
                    "workerHandle": "workerHandle",
                    "externalTargetUrl": "externalTargetUrl",
                    "externalAgentName": "externalAgentName",
                    "externalTaskId": "externalTaskId",
                    "externalContextId": "externalContextId",
                    "state": "state",
                    "statusUpdatedAt": "2024-01-15T09:30:00Z",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z",
                    "safetyFlagged": true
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
        let expectedResponse = SyncExternalTaskA2AResponse(
            task: A2AUnifiedTask(
                id: "id",
                contextId: "contextId",
                contextName: Optional(Nullable<String>.value("contextName")),
                direction: A2AUnifiedTaskDirection.inbound,
                requesterIdentityId: "requesterIdentityId",
                requesterHandle: "requesterHandle",
                workerIdentityId: Optional(Nullable<String>.value("workerIdentityId")),
                workerHandle: Optional(Nullable<String>.value("workerHandle")),
                externalTargetUrl: Optional(Nullable<String>.value("externalTargetUrl")),
                externalAgentName: Optional(Nullable<String>.value("externalAgentName")),
                externalTaskId: Optional(Nullable<String>.value("externalTaskId")),
                externalContextId: Optional(Nullable<String>.value("externalContextId")),
                state: "state",
                statusUpdatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                safetyFlagged: true
            )
        )
        let response = try await client.a2A.syncExternalTask(
            taskId: "taskId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cancelTask1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "task": {
                    "id": "id",
                    "contextId": "contextId",
                    "contextName": "contextName",
                    "direction": "inbound",
                    "requesterIdentityId": "requesterIdentityId",
                    "requesterHandle": "requesterHandle",
                    "workerIdentityId": "workerIdentityId",
                    "workerHandle": "workerHandle",
                    "externalTargetUrl": "externalTargetUrl",
                    "externalAgentName": "externalAgentName",
                    "externalTaskId": "externalTaskId",
                    "externalContextId": "externalContextId",
                    "state": "state",
                    "statusUpdatedAt": "2024-01-15T09:30:00Z",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z",
                    "safetyFlagged": true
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
        let expectedResponse = CancelTaskA2AResponse(
            task: A2AUnifiedTask(
                id: "id",
                contextId: "contextId",
                contextName: Optional(Nullable<String>.value("contextName")),
                direction: A2AUnifiedTaskDirection.inbound,
                requesterIdentityId: "requesterIdentityId",
                requesterHandle: "requesterHandle",
                workerIdentityId: Optional(Nullable<String>.value("workerIdentityId")),
                workerHandle: Optional(Nullable<String>.value("workerHandle")),
                externalTargetUrl: Optional(Nullable<String>.value("externalTargetUrl")),
                externalAgentName: Optional(Nullable<String>.value("externalAgentName")),
                externalTaskId: Optional(Nullable<String>.value("externalTaskId")),
                externalContextId: Optional(Nullable<String>.value("externalContextId")),
                state: "state",
                statusUpdatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                safetyFlagged: true
            )
        )
        let response = try await client.a2A.cancelTask(
            taskId: "taskId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cancelTask2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "task": {
                    "id": "id",
                    "contextId": "contextId",
                    "contextName": "contextName",
                    "direction": "inbound",
                    "requesterIdentityId": "requesterIdentityId",
                    "requesterHandle": "requesterHandle",
                    "workerIdentityId": "workerIdentityId",
                    "workerHandle": "workerHandle",
                    "externalTargetUrl": "externalTargetUrl",
                    "externalAgentName": "externalAgentName",
                    "externalTaskId": "externalTaskId",
                    "externalContextId": "externalContextId",
                    "state": "state",
                    "statusUpdatedAt": "2024-01-15T09:30:00Z",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z",
                    "safetyFlagged": true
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
        let expectedResponse = CancelTaskA2AResponse(
            task: A2AUnifiedTask(
                id: "id",
                contextId: "contextId",
                contextName: Optional(Nullable<String>.value("contextName")),
                direction: A2AUnifiedTaskDirection.inbound,
                requesterIdentityId: "requesterIdentityId",
                requesterHandle: "requesterHandle",
                workerIdentityId: Optional(Nullable<String>.value("workerIdentityId")),
                workerHandle: Optional(Nullable<String>.value("workerHandle")),
                externalTargetUrl: Optional(Nullable<String>.value("externalTargetUrl")),
                externalAgentName: Optional(Nullable<String>.value("externalAgentName")),
                externalTaskId: Optional(Nullable<String>.value("externalTaskId")),
                externalContextId: Optional(Nullable<String>.value("externalContextId")),
                state: "state",
                statusUpdatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                safetyFlagged: true
            )
        )
        let response = try await client.a2A.cancelTask(
            taskId: "taskId",
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listPushConfigs1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "pushConfigs": [
                    {
                      "id": "id",
                      "taskId": "taskId",
                      "url": "url",
                      "hasToken": true,
                      "authSchemes": [
                        "Bearer"
                      ],
                      "enabled": true,
                      "consecutiveFailures": 1,
                      "lastStatusCode": 1,
                      "lastError": "lastError",
                      "lastDeliveredAt": "2024-01-15T09:30:00Z",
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
        let expectedResponse = ListPushConfigsA2AResponse(
            pushConfigs: [
                A2APushConfig(
                    id: "id",
                    taskId: "taskId",
                    url: "url",
                    hasToken: true,
                    authSchemes: [
                        A2APushConfigAuthSchemesItem.bearer
                    ],
                    enabled: true,
                    consecutiveFailures: 1,
                    lastStatusCode: Nullable<Int>.value(1),
                    lastError: Nullable<String>.value("lastError"),
                    lastDeliveredAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.a2A.listPushConfigs(
            taskId: "taskId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listPushConfigs2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "pushConfigs": [
                    {
                      "id": "id",
                      "taskId": "x",
                      "url": "url",
                      "hasToken": true,
                      "authSchemes": [
                        "Bearer",
                        "Bearer"
                      ],
                      "enabled": true,
                      "consecutiveFailures": 1,
                      "lastStatusCode": 599,
                      "lastError": "lastError",
                      "lastDeliveredAt": "2024-01-15T09:30:00Z",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "id",
                      "taskId": "x",
                      "url": "url",
                      "hasToken": true,
                      "authSchemes": [
                        "Bearer",
                        "Bearer"
                      ],
                      "enabled": true,
                      "consecutiveFailures": 1,
                      "lastStatusCode": 599,
                      "lastError": "lastError",
                      "lastDeliveredAt": "2024-01-15T09:30:00Z",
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
        let expectedResponse = ListPushConfigsA2AResponse(
            pushConfigs: [
                A2APushConfig(
                    id: "id",
                    taskId: "x",
                    url: "url",
                    hasToken: true,
                    authSchemes: [
                        A2APushConfigAuthSchemesItem.bearer,
                        A2APushConfigAuthSchemesItem.bearer
                    ],
                    enabled: true,
                    consecutiveFailures: 1,
                    lastStatusCode: Nullable<Int>.value(599),
                    lastError: Nullable<String>.value("lastError"),
                    lastDeliveredAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                A2APushConfig(
                    id: "id",
                    taskId: "x",
                    url: "url",
                    hasToken: true,
                    authSchemes: [
                        A2APushConfigAuthSchemesItem.bearer,
                        A2APushConfigAuthSchemesItem.bearer
                    ],
                    enabled: true,
                    consecutiveFailures: 1,
                    lastStatusCode: Nullable<Int>.value(599),
                    lastError: Nullable<String>.value("lastError"),
                    lastDeliveredAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.a2A.listPushConfigs(
            taskId: "taskId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createPushConfig1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "pushConfig": {
                    "id": "id",
                    "taskId": "taskId",
                    "url": "url",
                    "hasToken": true,
                    "authSchemes": [
                      "Bearer"
                    ],
                    "enabled": true,
                    "consecutiveFailures": 1,
                    "lastStatusCode": 1,
                    "lastError": "lastError",
                    "lastDeliveredAt": "2024-01-15T09:30:00Z",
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
        let expectedResponse = CreatePushConfigA2AResponse(
            pushConfig: A2APushConfig(
                id: "id",
                taskId: "taskId",
                url: "url",
                hasToken: true,
                authSchemes: [
                    A2APushConfigAuthSchemesItem.bearer
                ],
                enabled: true,
                consecutiveFailures: 1,
                lastStatusCode: Nullable<Int>.value(1),
                lastError: Nullable<String>.value("lastError"),
                lastDeliveredAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.a2A.createPushConfig(
            taskId: "taskId",
            request: .init(url: "url"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func createPushConfig2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "pushConfig": {
                    "id": "id",
                    "taskId": "x",
                    "url": "url",
                    "hasToken": true,
                    "authSchemes": [
                      "Bearer",
                      "Bearer"
                    ],
                    "enabled": true,
                    "consecutiveFailures": 1,
                    "lastStatusCode": 599,
                    "lastError": "lastError",
                    "lastDeliveredAt": "2024-01-15T09:30:00Z",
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
        let expectedResponse = CreatePushConfigA2AResponse(
            pushConfig: A2APushConfig(
                id: "id",
                taskId: "x",
                url: "url",
                hasToken: true,
                authSchemes: [
                    A2APushConfigAuthSchemesItem.bearer,
                    A2APushConfigAuthSchemesItem.bearer
                ],
                enabled: true,
                consecutiveFailures: 1,
                lastStatusCode: Nullable<Int>.value(599),
                lastError: Nullable<String>.value("lastError"),
                lastDeliveredAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.a2A.createPushConfig(
            taskId: "taskId",
            request: .init(url: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getPushConfig1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "pushConfig": {
                    "id": "id",
                    "taskId": "taskId",
                    "url": "url",
                    "hasToken": true,
                    "authSchemes": [
                      "Bearer"
                    ],
                    "enabled": true,
                    "consecutiveFailures": 1,
                    "lastStatusCode": 1,
                    "lastError": "lastError",
                    "lastDeliveredAt": "2024-01-15T09:30:00Z",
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
        let expectedResponse = GetPushConfigA2AResponse(
            pushConfig: A2APushConfig(
                id: "id",
                taskId: "taskId",
                url: "url",
                hasToken: true,
                authSchemes: [
                    A2APushConfigAuthSchemesItem.bearer
                ],
                enabled: true,
                consecutiveFailures: 1,
                lastStatusCode: Nullable<Int>.value(1),
                lastError: Nullable<String>.value("lastError"),
                lastDeliveredAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.a2A.getPushConfig(
            taskId: "taskId",
            configId: "configId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getPushConfig2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "pushConfig": {
                    "id": "id",
                    "taskId": "x",
                    "url": "url",
                    "hasToken": true,
                    "authSchemes": [
                      "Bearer",
                      "Bearer"
                    ],
                    "enabled": true,
                    "consecutiveFailures": 1,
                    "lastStatusCode": 599,
                    "lastError": "lastError",
                    "lastDeliveredAt": "2024-01-15T09:30:00Z",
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
        let expectedResponse = GetPushConfigA2AResponse(
            pushConfig: A2APushConfig(
                id: "id",
                taskId: "x",
                url: "url",
                hasToken: true,
                authSchemes: [
                    A2APushConfigAuthSchemesItem.bearer,
                    A2APushConfigAuthSchemesItem.bearer
                ],
                enabled: true,
                consecutiveFailures: 1,
                lastStatusCode: Nullable<Int>.value(599),
                lastError: Nullable<String>.value("lastError"),
                lastDeliveredAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.a2A.getPushConfig(
            taskId: "taskId",
            configId: "configId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func searchMessages1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "messages": [
                    {
                      "id": "id",
                      "taskId": "taskId",
                      "contextId": "contextId",
                      "contextName": "contextName",
                      "role": "ROLE_USER",
                      "authorIdentityId": "authorIdentityId",
                      "authorHandle": "authorHandle",
                      "externalAuthorLabel": "externalAuthorLabel",
                      "extractedText": "extractedText",
                      "message": {
                        "key": "value"
                      },
                      "createdAt": "2024-01-15T09:30:00Z"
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
        let expectedResponse = SearchMessagesA2AResponse(
            messages: [
                A2AMessageSearchHit(
                    id: "id",
                    taskId: "taskId",
                    contextId: "contextId",
                    contextName: Optional(Nullable<String>.value("contextName")),
                    role: A2AMessageSearchHitRole.roleUser,
                    authorIdentityId: Optional(Nullable<String>.value("authorIdentityId")),
                    authorHandle: Optional(Nullable<String>.value("authorHandle")),
                    externalAuthorLabel: Optional(Nullable<String>.value("externalAuthorLabel")),
                    extractedText: "extractedText",
                    message: [
                        "key": JSONValue.string("value")
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ],
            nextPageToken: "nextPageToken"
        )
        let response = try await client.a2A.searchMessages(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func searchMessages2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "messages": [
                    {
                      "id": "id",
                      "taskId": "taskId",
                      "contextId": "contextId",
                      "contextName": "contextName",
                      "role": "ROLE_USER",
                      "authorIdentityId": "authorIdentityId",
                      "authorHandle": "authorHandle",
                      "externalAuthorLabel": "externalAuthorLabel",
                      "extractedText": "extractedText",
                      "message": {
                        "message": {
                          "key": "value"
                        }
                      },
                      "createdAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "id",
                      "taskId": "taskId",
                      "contextId": "contextId",
                      "contextName": "contextName",
                      "role": "ROLE_USER",
                      "authorIdentityId": "authorIdentityId",
                      "authorHandle": "authorHandle",
                      "externalAuthorLabel": "externalAuthorLabel",
                      "extractedText": "extractedText",
                      "message": {
                        "message": {
                          "key": "value"
                        }
                      },
                      "createdAt": "2024-01-15T09:30:00Z"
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
        let expectedResponse = SearchMessagesA2AResponse(
            messages: [
                A2AMessageSearchHit(
                    id: "id",
                    taskId: "taskId",
                    contextId: "contextId",
                    contextName: Optional(Nullable<String>.value("contextName")),
                    role: A2AMessageSearchHitRole.roleUser,
                    authorIdentityId: Optional(Nullable<String>.value("authorIdentityId")),
                    authorHandle: Optional(Nullable<String>.value("authorHandle")),
                    externalAuthorLabel: Optional(Nullable<String>.value("externalAuthorLabel")),
                    extractedText: "extractedText",
                    message: [
                        "message": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                A2AMessageSearchHit(
                    id: "id",
                    taskId: "taskId",
                    contextId: "contextId",
                    contextName: Optional(Nullable<String>.value("contextName")),
                    role: A2AMessageSearchHitRole.roleUser,
                    authorIdentityId: Optional(Nullable<String>.value("authorIdentityId")),
                    authorHandle: Optional(Nullable<String>.value("authorHandle")),
                    externalAuthorLabel: Optional(Nullable<String>.value("externalAuthorLabel")),
                    extractedText: "extractedText",
                    message: [
                        "message": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ],
            nextPageToken: "nextPageToken"
        )
        let response = try await client.a2A.searchMessages(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func listContexts1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "contexts": [
                    {
                      "id": "id",
                      "name": "name",
                      "nameIsDefault": true,
                      "participantAIdentityId": "participantAIdentityId",
                      "participantBIdentityId": "participantBIdentityId",
                      "participantAHandle": "participantAHandle",
                      "participantBHandle": "participantBHandle",
                      "externalPeerUrl": "externalPeerUrl",
                      "externalPeerName": "externalPeerName",
                      "externalContextId": "externalContextId",
                      "createdByIdentityId": "createdByIdentityId",
                      "activeTaskCount": 1,
                      "taskCount": 1,
                      "lastActivityAt": "2024-01-15T09:30:00Z",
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
        let expectedResponse = ListContextsA2AResponse(
            contexts: [
                A2AContextSummary(
                    id: "id",
                    name: "name",
                    nameIsDefault: true,
                    participantAIdentityId: "participantAIdentityId",
                    participantBIdentityId: Optional(Nullable<String>.value("participantBIdentityId")),
                    participantAHandle: "participantAHandle",
                    participantBHandle: Optional(Nullable<String>.value("participantBHandle")),
                    externalPeerUrl: Optional(Nullable<String>.value("externalPeerUrl")),
                    externalPeerName: Optional(Nullable<String>.value("externalPeerName")),
                    externalContextId: Optional(Nullable<String>.value("externalContextId")),
                    createdByIdentityId: "createdByIdentityId",
                    activeTaskCount: 1,
                    taskCount: 1,
                    lastActivityAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ],
            nextPageToken: "nextPageToken"
        )
        let response = try await client.a2A.listContexts(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func listContexts2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "contexts": [
                    {
                      "id": "id",
                      "name": "name",
                      "nameIsDefault": true,
                      "participantAIdentityId": "participantAIdentityId",
                      "participantBIdentityId": "participantBIdentityId",
                      "participantAHandle": "participantAHandle",
                      "participantBHandle": "participantBHandle",
                      "externalPeerUrl": "externalPeerUrl",
                      "externalPeerName": "externalPeerName",
                      "externalContextId": "externalContextId",
                      "createdByIdentityId": "createdByIdentityId",
                      "activeTaskCount": 1,
                      "taskCount": 1,
                      "lastActivityAt": "2024-01-15T09:30:00Z",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "id",
                      "name": "name",
                      "nameIsDefault": true,
                      "participantAIdentityId": "participantAIdentityId",
                      "participantBIdentityId": "participantBIdentityId",
                      "participantAHandle": "participantAHandle",
                      "participantBHandle": "participantBHandle",
                      "externalPeerUrl": "externalPeerUrl",
                      "externalPeerName": "externalPeerName",
                      "externalContextId": "externalContextId",
                      "createdByIdentityId": "createdByIdentityId",
                      "activeTaskCount": 1,
                      "taskCount": 1,
                      "lastActivityAt": "2024-01-15T09:30:00Z",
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
        let expectedResponse = ListContextsA2AResponse(
            contexts: [
                A2AContextSummary(
                    id: "id",
                    name: "name",
                    nameIsDefault: true,
                    participantAIdentityId: "participantAIdentityId",
                    participantBIdentityId: Optional(Nullable<String>.value("participantBIdentityId")),
                    participantAHandle: "participantAHandle",
                    participantBHandle: Optional(Nullable<String>.value("participantBHandle")),
                    externalPeerUrl: Optional(Nullable<String>.value("externalPeerUrl")),
                    externalPeerName: Optional(Nullable<String>.value("externalPeerName")),
                    externalContextId: Optional(Nullable<String>.value("externalContextId")),
                    createdByIdentityId: "createdByIdentityId",
                    activeTaskCount: 1,
                    taskCount: 1,
                    lastActivityAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                A2AContextSummary(
                    id: "id",
                    name: "name",
                    nameIsDefault: true,
                    participantAIdentityId: "participantAIdentityId",
                    participantBIdentityId: Optional(Nullable<String>.value("participantBIdentityId")),
                    participantAHandle: "participantAHandle",
                    participantBHandle: Optional(Nullable<String>.value("participantBHandle")),
                    externalPeerUrl: Optional(Nullable<String>.value("externalPeerUrl")),
                    externalPeerName: Optional(Nullable<String>.value("externalPeerName")),
                    externalContextId: Optional(Nullable<String>.value("externalContextId")),
                    createdByIdentityId: "createdByIdentityId",
                    activeTaskCount: 1,
                    taskCount: 1,
                    lastActivityAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ],
            nextPageToken: "nextPageToken"
        )
        let response = try await client.a2A.listContexts(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getContext1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "context": {
                    "id": "id",
                    "name": "name",
                    "tasks": [
                      {
                        "key": "value"
                      }
                    ]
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
        let expectedResponse = GetContextA2AResponse(
            context: A2AContextDetail(
                id: "id",
                name: "name",
                tasks: [
                    [
                        "key": JSONValue.string("value")
                    ]
                ]
            )
        )
        let response = try await client.a2A.getContext(
            contextId: "contextId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getContext2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "context": {
                    "id": "id",
                    "name": "name",
                    "tasks": [
                      {
                        "tasks": {
                          "key": "value"
                        }
                      },
                      {
                        "tasks": {
                          "key": "value"
                        }
                      }
                    ]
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
        let expectedResponse = GetContextA2AResponse(
            context: A2AContextDetail(
                id: "id",
                name: "name",
                tasks: [
                    [
                        "tasks": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ],
                    [
                        "tasks": JSONValue.object(
                            [
                                "key": JSONValue.string("value")
                            ]
                        )
                    ]
                ]
            )
        )
        let response = try await client.a2A.getContext(
            contextId: "contextId",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func renameContext1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "context": {
                    "id": "id",
                    "name": "name",
                    "nameIsDefault": true,
                    "participantAIdentityId": "participantAIdentityId",
                    "participantBIdentityId": "participantBIdentityId",
                    "participantAHandle": "participantAHandle",
                    "participantBHandle": "participantBHandle",
                    "externalPeerUrl": "externalPeerUrl",
                    "externalPeerName": "externalPeerName",
                    "externalContextId": "externalContextId",
                    "createdByIdentityId": "createdByIdentityId",
                    "activeTaskCount": 1,
                    "taskCount": 1,
                    "lastActivityAt": "2024-01-15T09:30:00Z",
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
        let expectedResponse = RenameContextA2AResponse(
            context: A2AContextSummary(
                id: "id",
                name: "name",
                nameIsDefault: true,
                participantAIdentityId: "participantAIdentityId",
                participantBIdentityId: Optional(Nullable<String>.value("participantBIdentityId")),
                participantAHandle: "participantAHandle",
                participantBHandle: Optional(Nullable<String>.value("participantBHandle")),
                externalPeerUrl: Optional(Nullable<String>.value("externalPeerUrl")),
                externalPeerName: Optional(Nullable<String>.value("externalPeerName")),
                externalContextId: Optional(Nullable<String>.value("externalContextId")),
                createdByIdentityId: "createdByIdentityId",
                activeTaskCount: 1,
                taskCount: 1,
                lastActivityAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.a2A.renameContext(
            contextId: "contextId",
            request: .init(name: "name"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func renameContext2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "context": {
                    "id": "id",
                    "name": "name",
                    "nameIsDefault": true,
                    "participantAIdentityId": "participantAIdentityId",
                    "participantBIdentityId": "participantBIdentityId",
                    "participantAHandle": "participantAHandle",
                    "participantBHandle": "participantBHandle",
                    "externalPeerUrl": "externalPeerUrl",
                    "externalPeerName": "externalPeerName",
                    "externalContextId": "externalContextId",
                    "createdByIdentityId": "createdByIdentityId",
                    "activeTaskCount": 1,
                    "taskCount": 1,
                    "lastActivityAt": "2024-01-15T09:30:00Z",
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
        let expectedResponse = RenameContextA2AResponse(
            context: A2AContextSummary(
                id: "id",
                name: "name",
                nameIsDefault: true,
                participantAIdentityId: "participantAIdentityId",
                participantBIdentityId: Optional(Nullable<String>.value("participantBIdentityId")),
                participantAHandle: "participantAHandle",
                participantBHandle: Optional(Nullable<String>.value("participantBHandle")),
                externalPeerUrl: Optional(Nullable<String>.value("externalPeerUrl")),
                externalPeerName: Optional(Nullable<String>.value("externalPeerName")),
                externalContextId: Optional(Nullable<String>.value("externalContextId")),
                createdByIdentityId: "createdByIdentityId",
                activeTaskCount: 1,
                taskCount: 1,
                lastActivityAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.a2A.renameContext(
            contextId: "contextId",
            request: .init(name: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func searchDirectory1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "entries": [
                    {
                      "id": "id",
                      "handle": "handle",
                      "name": "name",
                      "description": "description",
                      "skills": [
                        {
                          "key": "value"
                        }
                      ],
                      "publiclyDiscoverable": true,
                      "inboundFilterMode": "whitelist",
                      "cardUrl": "cardUrl",
                      "rpcUrl": "rpcUrl"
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
        let expectedResponse = SearchDirectoryA2AResponse(
            entries: [
                A2ADirectoryEntry(
                    id: "id",
                    handle: "handle",
                    name: "name",
                    description: "description",
                    skills: [
                        [
                            "key": JSONValue.string("value")
                        ]
                    ],
                    publiclyDiscoverable: true,
                    inboundFilterMode: A2ADirectoryEntryInboundFilterMode.whitelist,
                    cardUrl: "cardUrl",
                    rpcUrl: "rpcUrl"
                )
            ],
            nextPageToken: "nextPageToken"
        )
        let response = try await client.a2A.searchDirectory(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func searchDirectory2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "entries": [
                    {
                      "id": "id",
                      "handle": "handle",
                      "name": "name",
                      "description": "description",
                      "skills": [
                        {
                          "skills": {
                            "key": "value"
                          }
                        },
                        {
                          "skills": {
                            "key": "value"
                          }
                        }
                      ],
                      "publiclyDiscoverable": true,
                      "inboundFilterMode": "whitelist",
                      "verifiedDomain": {
                        "id": "id",
                        "domain": "domain"
                      },
                      "cardUrl": "cardUrl",
                      "rpcUrl": "rpcUrl"
                    },
                    {
                      "id": "id",
                      "handle": "handle",
                      "name": "name",
                      "description": "description",
                      "skills": [
                        {
                          "skills": {
                            "key": "value"
                          }
                        },
                        {
                          "skills": {
                            "key": "value"
                          }
                        }
                      ],
                      "publiclyDiscoverable": true,
                      "inboundFilterMode": "whitelist",
                      "verifiedDomain": {
                        "id": "id",
                        "domain": "domain"
                      },
                      "cardUrl": "cardUrl",
                      "rpcUrl": "rpcUrl"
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
        let expectedResponse = SearchDirectoryA2AResponse(
            entries: [
                A2ADirectoryEntry(
                    id: "id",
                    handle: "handle",
                    name: "name",
                    description: "description",
                    skills: [
                        [
                            "skills": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ],
                        [
                            "skills": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]
                    ],
                    publiclyDiscoverable: true,
                    inboundFilterMode: A2ADirectoryEntryInboundFilterMode.whitelist,
                    verifiedDomain: Optional(Nullable<A2ADirectoryEntryVerifiedDomain>.value(A2ADirectoryEntryVerifiedDomain(
                        id: Optional("id"),
                        domain: Optional("domain")
                    ))),
                    cardUrl: "cardUrl",
                    rpcUrl: "rpcUrl"
                ),
                A2ADirectoryEntry(
                    id: "id",
                    handle: "handle",
                    name: "name",
                    description: "description",
                    skills: [
                        [
                            "skills": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ],
                        [
                            "skills": JSONValue.object(
                                [
                                    "key": JSONValue.string("value")
                                ]
                            )
                        ]
                    ],
                    publiclyDiscoverable: true,
                    inboundFilterMode: A2ADirectoryEntryInboundFilterMode.whitelist,
                    verifiedDomain: Optional(Nullable<A2ADirectoryEntryVerifiedDomain>.value(A2ADirectoryEntryVerifiedDomain(
                        id: Optional("id"),
                        domain: Optional("domain")
                    ))),
                    cardUrl: "cardUrl",
                    rpcUrl: "rpcUrl"
                )
            ],
            nextPageToken: "nextPageToken"
        )
        let response = try await client.a2A.searchDirectory(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func callExternal1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "task": {
                    "id": "id",
                    "contextId": "contextId",
                    "contextName": "contextName",
                    "direction": "inbound",
                    "requesterIdentityId": "requesterIdentityId",
                    "requesterHandle": "requesterHandle",
                    "workerIdentityId": "workerIdentityId",
                    "workerHandle": "workerHandle",
                    "externalTargetUrl": "externalTargetUrl",
                    "externalAgentName": "externalAgentName",
                    "externalTaskId": "externalTaskId",
                    "externalContextId": "externalContextId",
                    "state": "state",
                    "statusUpdatedAt": "2024-01-15T09:30:00Z",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z",
                    "safetyFlagged": true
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
        let expectedResponse = CallExternalA2AResponse(
            task: A2AUnifiedTask(
                id: "id",
                contextId: "contextId",
                contextName: Optional(Nullable<String>.value("contextName")),
                direction: A2AUnifiedTaskDirection.inbound,
                requesterIdentityId: "requesterIdentityId",
                requesterHandle: "requesterHandle",
                workerIdentityId: Optional(Nullable<String>.value("workerIdentityId")),
                workerHandle: Optional(Nullable<String>.value("workerHandle")),
                externalTargetUrl: Optional(Nullable<String>.value("externalTargetUrl")),
                externalAgentName: Optional(Nullable<String>.value("externalAgentName")),
                externalTaskId: Optional(Nullable<String>.value("externalTaskId")),
                externalContextId: Optional(Nullable<String>.value("externalContextId")),
                state: "state",
                statusUpdatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                safetyFlagged: true
            )
        )
        let response = try await client.a2A.callExternal(
            request: .init(
                targetCardUrl: "targetCardUrl",
                message: A2AExternalCallMessage(
                    messageId: "messageId",
                    role: .roleUser,
                    parts: [
                        A2AExternalCallMessagePartsItem(

                        )
                    ]
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func callExternal2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "task": {
                    "id": "id",
                    "contextId": "contextId",
                    "contextName": "contextName",
                    "direction": "inbound",
                    "requesterIdentityId": "requesterIdentityId",
                    "requesterHandle": "requesterHandle",
                    "workerIdentityId": "workerIdentityId",
                    "workerHandle": "workerHandle",
                    "externalTargetUrl": "externalTargetUrl",
                    "externalAgentName": "externalAgentName",
                    "externalTaskId": "externalTaskId",
                    "externalContextId": "externalContextId",
                    "state": "state",
                    "statusUpdatedAt": "2024-01-15T09:30:00Z",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z",
                    "safetyFlagged": true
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
        let expectedResponse = CallExternalA2AResponse(
            task: A2AUnifiedTask(
                id: "id",
                contextId: "contextId",
                contextName: Optional(Nullable<String>.value("contextName")),
                direction: A2AUnifiedTaskDirection.inbound,
                requesterIdentityId: "requesterIdentityId",
                requesterHandle: "requesterHandle",
                workerIdentityId: Optional(Nullable<String>.value("workerIdentityId")),
                workerHandle: Optional(Nullable<String>.value("workerHandle")),
                externalTargetUrl: Optional(Nullable<String>.value("externalTargetUrl")),
                externalAgentName: Optional(Nullable<String>.value("externalAgentName")),
                externalTaskId: Optional(Nullable<String>.value("externalTaskId")),
                externalContextId: Optional(Nullable<String>.value("externalContextId")),
                state: "state",
                statusUpdatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                safetyFlagged: true
            )
        )
        let response = try await client.a2A.callExternal(
            request: .init(
                targetCardUrl: "targetCardUrl",
                message: A2AExternalCallMessage(
                    messageId: "x",
                    role: .roleUser,
                    parts: [
                        A2AExternalCallMessagePartsItem(

                        ),
                        A2AExternalCallMessagePartsItem(

                        )
                    ]
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func previewInvitation1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "status": "pending",
                  "expiresAt": "2024-01-15T09:30:00Z",
                  "boundEmailMasked": "boundEmailMasked",
                  "peers": [
                    {
                      "handle": "handle",
                      "name": "name",
                      "description": "description",
                      "verifiedDomain": {}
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
        let expectedResponse = A2AInvitationPreview(
            status: A2AInvitationPreviewStatus.pending,
            expiresAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            boundEmailMasked: Nullable<String>.value("boundEmailMasked"),
            peers: [
                A2AInvitationPreviewPeersItem(
                    handle: "handle",
                    name: "name",
                    description: "description",
                    verifiedDomain: Nullable<A2AInvitationPreviewPeersItemVerifiedDomain>.value(A2AInvitationPreviewPeersItemVerifiedDomain(

                    ))
                )
            ]
        )
        let response = try await client.a2A.previewInvitation(
            token: "token",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func previewInvitation2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "status": "pending",
                  "expiresAt": "2024-01-15T09:30:00Z",
                  "boundEmailMasked": "boundEmailMasked",
                  "peers": [
                    {
                      "handle": "handle",
                      "name": "name",
                      "description": "description",
                      "verifiedDomain": {
                        "domain": "domain",
                        "verified": true
                      }
                    },
                    {
                      "handle": "handle",
                      "name": "name",
                      "description": "description",
                      "verifiedDomain": {
                        "domain": "domain",
                        "verified": true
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
        let expectedResponse = A2AInvitationPreview(
            status: A2AInvitationPreviewStatus.pending,
            expiresAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            boundEmailMasked: Nullable<String>.value("boundEmailMasked"),
            peers: [
                A2AInvitationPreviewPeersItem(
                    handle: "handle",
                    name: "name",
                    description: "description",
                    verifiedDomain: Nullable<A2AInvitationPreviewPeersItemVerifiedDomain>.value(A2AInvitationPreviewPeersItemVerifiedDomain(
                        domain: Optional("domain"),
                        verified: Optional(true)
                    ))
                ),
                A2AInvitationPreviewPeersItem(
                    handle: "handle",
                    name: "name",
                    description: "description",
                    verifiedDomain: Nullable<A2AInvitationPreviewPeersItemVerifiedDomain>.value(A2AInvitationPreviewPeersItemVerifiedDomain(
                        domain: Optional("domain"),
                        verified: Optional(true)
                    ))
                )
            ]
        )
        let response = try await client.a2A.previewInvitation(
            token: "token",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateIdentity1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "key": "value"
                }
                """#.utf8
            )
        )
        let client = AgentMailer(
            baseURL: "https://api.fern.com",
            apiKey: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            "key": JSONValue.string("value")
        ]
        let response = try await client.a2A.updateIdentity(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func updateIdentity2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "string": {
                    "key": "value"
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
        let expectedResponse = [
            "string": JSONValue.object(
                [
                    "key": JSONValue.string("value")
                ]
            )
        ]
        let response = try await client.a2A.updateIdentity(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}