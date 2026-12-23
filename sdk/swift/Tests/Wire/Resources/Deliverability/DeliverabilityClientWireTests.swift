import Foundation
import Testing
import AgentMailer

@Suite("DeliverabilityClient Wire Tests") struct DeliverabilityClientWireTests {
    @Test func summary1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "scope": "organization",
                  "range": "7d",
                  "healthStatus": "healthy",
                  "rates": {
                    "deliveryRate": 1.1,
                    "bounceRate": 1.1,
                    "complaintRate": 1.1
                  },
                  "totals": {
                    "outboundSent": 1,
                    "outboundDelivered": 1,
                    "bounced": 1,
                    "hardBounced": 1,
                    "softBounced": 1,
                    "complained": 1,
                    "rejected": 1,
                    "suppressedCount": 1
                  },
                  "domains": [
                    {
                      "domain": "domain",
                      "totalEvents": 1,
                      "delivered": 1,
                      "bounced": 1,
                      "hardBounced": 1,
                      "softBounced": 1,
                      "complained": 1,
                      "rejected": 1,
                      "deliveryRate": 1.1,
                      "bounceRate": 1.1,
                      "topDiagnosticCode": "topDiagnosticCode"
                    }
                  ],
                  "recentFailures": [
                    {
                      "id": "id",
                      "messageId": "messageId",
                      "inboxId": "inboxId",
                      "status": "bounced",
                      "recipientEmail": "recipientEmail",
                      "recipientDomain": "recipientDomain",
                      "bounceType": "bounceType",
                      "bounceSubType": "bounceSubType",
                      "smtpStatus": "smtpStatus",
                      "diagnosticCode": "diagnosticCode",
                      "feedbackType": "feedbackType",
                      "occurredAt": "occurredAt"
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
        let expectedResponse = DeliverabilitySummary(
            scope: DeliverabilitySummaryScope.organization,
            range: DeliverabilitySummaryRange.sevenD,
            healthStatus: DeliverabilitySummaryHealthStatus.healthy,
            rates: DeliverabilitySummaryRates(
                deliveryRate: 1.1,
                bounceRate: 1.1,
                complaintRate: 1.1
            ),
            totals: DeliverabilitySummaryTotals(
                outboundSent: 1,
                outboundDelivered: 1,
                bounced: 1,
                hardBounced: 1,
                softBounced: 1,
                complained: 1,
                rejected: 1,
                suppressedCount: 1
            ),
            domains: [
                DeliverabilityDomainBreakdown(
                    domain: "domain",
                    totalEvents: 1,
                    delivered: 1,
                    bounced: 1,
                    hardBounced: 1,
                    softBounced: 1,
                    complained: 1,
                    rejected: 1,
                    deliveryRate: 1.1,
                    bounceRate: 1.1,
                    topDiagnosticCode: Nullable<String>.value("topDiagnosticCode")
                )
            ],
            recentFailures: [
                DeliverabilityFailureItem(
                    id: "id",
                    messageId: "messageId",
                    inboxId: "inboxId",
                    status: DeliverabilityFailureItemStatus.bounced,
                    recipientEmail: "recipientEmail",
                    recipientDomain: "recipientDomain",
                    bounceType: Nullable<String>.value("bounceType"),
                    bounceSubType: Nullable<String>.value("bounceSubType"),
                    smtpStatus: Nullable<String>.value("smtpStatus"),
                    diagnosticCode: Nullable<String>.value("diagnosticCode"),
                    feedbackType: Nullable<String>.value("feedbackType"),
                    occurredAt: "occurredAt"
                )
            ]
        )
        let response = try await client.deliverability.summary(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func summary2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "scope": "organization",
                  "range": "7d",
                  "healthStatus": "healthy",
                  "rates": {
                    "deliveryRate": 1,
                    "bounceRate": 1,
                    "complaintRate": 1
                  },
                  "totals": {
                    "outboundSent": 1,
                    "outboundDelivered": 1,
                    "bounced": 1,
                    "hardBounced": 1,
                    "softBounced": 1,
                    "complained": 1,
                    "rejected": 1,
                    "suppressedCount": 1
                  },
                  "domains": [
                    {
                      "domain": "domain",
                      "totalEvents": 1,
                      "delivered": 1,
                      "bounced": 1,
                      "hardBounced": 1,
                      "softBounced": 1,
                      "complained": 1,
                      "rejected": 1,
                      "deliveryRate": 1,
                      "bounceRate": 1,
                      "topDiagnosticCode": "topDiagnosticCode"
                    },
                    {
                      "domain": "domain",
                      "totalEvents": 1,
                      "delivered": 1,
                      "bounced": 1,
                      "hardBounced": 1,
                      "softBounced": 1,
                      "complained": 1,
                      "rejected": 1,
                      "deliveryRate": 1,
                      "bounceRate": 1,
                      "topDiagnosticCode": "topDiagnosticCode"
                    }
                  ],
                  "recentFailures": [
                    {
                      "id": "id",
                      "messageId": "messageId",
                      "inboxId": "inboxId",
                      "status": "bounced",
                      "recipientEmail": "recipientEmail",
                      "recipientDomain": "recipientDomain",
                      "bounceType": "bounceType",
                      "bounceSubType": "bounceSubType",
                      "smtpStatus": "smtpStatus",
                      "diagnosticCode": "diagnosticCode",
                      "feedbackType": "feedbackType",
                      "occurredAt": "occurredAt"
                    },
                    {
                      "id": "id",
                      "messageId": "messageId",
                      "inboxId": "inboxId",
                      "status": "bounced",
                      "recipientEmail": "recipientEmail",
                      "recipientDomain": "recipientDomain",
                      "bounceType": "bounceType",
                      "bounceSubType": "bounceSubType",
                      "smtpStatus": "smtpStatus",
                      "diagnosticCode": "diagnosticCode",
                      "feedbackType": "feedbackType",
                      "occurredAt": "occurredAt"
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
        let expectedResponse = DeliverabilitySummary(
            scope: DeliverabilitySummaryScope.organization,
            range: DeliverabilitySummaryRange.sevenD,
            healthStatus: DeliverabilitySummaryHealthStatus.healthy,
            rates: DeliverabilitySummaryRates(
                deliveryRate: 1,
                bounceRate: 1,
                complaintRate: 1
            ),
            totals: DeliverabilitySummaryTotals(
                outboundSent: 1,
                outboundDelivered: 1,
                bounced: 1,
                hardBounced: 1,
                softBounced: 1,
                complained: 1,
                rejected: 1,
                suppressedCount: 1
            ),
            domains: [
                DeliverabilityDomainBreakdown(
                    domain: "domain",
                    totalEvents: 1,
                    delivered: 1,
                    bounced: 1,
                    hardBounced: 1,
                    softBounced: 1,
                    complained: 1,
                    rejected: 1,
                    deliveryRate: 1,
                    bounceRate: 1,
                    topDiagnosticCode: Nullable<String>.value("topDiagnosticCode")
                ),
                DeliverabilityDomainBreakdown(
                    domain: "domain",
                    totalEvents: 1,
                    delivered: 1,
                    bounced: 1,
                    hardBounced: 1,
                    softBounced: 1,
                    complained: 1,
                    rejected: 1,
                    deliveryRate: 1,
                    bounceRate: 1,
                    topDiagnosticCode: Nullable<String>.value("topDiagnosticCode")
                )
            ],
            recentFailures: [
                DeliverabilityFailureItem(
                    id: "id",
                    messageId: "messageId",
                    inboxId: "inboxId",
                    status: DeliverabilityFailureItemStatus.bounced,
                    recipientEmail: "recipientEmail",
                    recipientDomain: "recipientDomain",
                    bounceType: Nullable<String>.value("bounceType"),
                    bounceSubType: Nullable<String>.value("bounceSubType"),
                    smtpStatus: Nullable<String>.value("smtpStatus"),
                    diagnosticCode: Nullable<String>.value("diagnosticCode"),
                    feedbackType: Nullable<String>.value("feedbackType"),
                    occurredAt: "occurredAt"
                ),
                DeliverabilityFailureItem(
                    id: "id",
                    messageId: "messageId",
                    inboxId: "inboxId",
                    status: DeliverabilityFailureItemStatus.bounced,
                    recipientEmail: "recipientEmail",
                    recipientDomain: "recipientDomain",
                    bounceType: Nullable<String>.value("bounceType"),
                    bounceSubType: Nullable<String>.value("bounceSubType"),
                    smtpStatus: Nullable<String>.value("smtpStatus"),
                    diagnosticCode: Nullable<String>.value("diagnosticCode"),
                    feedbackType: Nullable<String>.value("feedbackType"),
                    occurredAt: "occurredAt"
                )
            ]
        )
        let response = try await client.deliverability.summary(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }
}