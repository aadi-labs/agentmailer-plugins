# Reference
## agent
<details><summary><code>client.agent.<a href="/Sources/Resources/Agent/AgentClient.swift">bootstrap</a>(idempotencyKey: String, request: Requests.BootstrapRequest, requestOptions: RequestOptions?) -> BootstrapResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create an approved agent's inbox
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.agent.bootstrap(
        idempotencyKey: "Idempotency-Key",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**idempotencyKey:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.BootstrapRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agent.<a href="/Sources/Resources/Agent/AgentClient.swift">signUp</a>(request: Requests.SignUpAgentRequest, requestOptions: RequestOptions?) -> SignUpAgentResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Start human approval for an agent
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.agent.signUp(request: .init(
        humanEmail: "human_email",
        username: "username"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.SignUpAgentRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## inboxes
<details><summary><code>client.inboxes.<a href="/Sources/Resources/Inboxes/InboxesClient.swift">list</a>(limit: Int?, pageToken: String?, requestOptions: RequestOptions?) -> ListInboxesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List inboxes
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.inboxes.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/Sources/Resources/Inboxes/InboxesClient.swift">create</a>(idempotencyKey: String?, request: Requests.InboxCreate, requestOptions: RequestOptions?) -> CreateInboxesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create an inbox
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.inboxes.create(request: .init())
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**idempotencyKey:** `String?` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.InboxCreate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/Sources/Resources/Inboxes/InboxesClient.swift">get</a>(inboxId: String, requestOptions: RequestOptions?) -> GetInboxesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an inbox
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.inboxes.get(inboxId: "inboxId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/Sources/Resources/Inboxes/InboxesClient.swift">delete</a>(inboxId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete an inbox
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.inboxes.delete(inboxId: "inboxId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/Sources/Resources/Inboxes/InboxesClient.swift">update</a>(inboxId: String, request: Requests.InboxUpdate, requestOptions: RequestOptions?) -> UpdateInboxesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update an inbox
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.inboxes.update(
        inboxId: "inboxId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.InboxUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/Sources/Resources/Inboxes/InboxesClient.swift">issueCredentials</a>(inboxId: String, requestOptions: RequestOptions?) -> IssueCredentialsInboxesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Issue new IMAP and SMTP credentials
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.inboxes.issueCredentials(inboxId: "inboxId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## messages
<details><summary><code>client.messages.<a href="/Sources/Resources/Messages/MessagesClient.swift">list</a>(inboxId: String, limit: Int?, pageToken: String?, threadId: String?, label: String?, query: String?, before: Date?, after: Date?, direction: ListMessagesRequestDirection?, unreadOnly: Bool?, starredOnly: Bool?, includeArchived: Bool?, requestOptions: RequestOptions?) -> ListMessagesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List or search messages
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.messages.list(inboxId: "inboxId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**threadId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**label:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**before:** `Date?` 
    
</dd>
</dl>

<dl>
<dd>

**after:** `Date?` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `ListMessagesRequestDirection?` 
    
</dd>
</dl>

<dl>
<dd>

**unreadOnly:** `Bool?` — Alias: unreadOnly
    
</dd>
</dl>

<dl>
<dd>

**starredOnly:** `Bool?` — Alias: starredOnly
    
</dd>
</dl>

<dl>
<dd>

**includeArchived:** `Bool?` — Alias: includeArchived
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/Sources/Resources/Messages/MessagesClient.swift">send</a>(inboxId: String, idempotencyKey: String, request: MessageCompose, requestOptions: RequestOptions?) -> SendMessagesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Send a message
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.messages.send(
        inboxId: "inboxId",
        idempotencyKey: "Idempotency-Key",
        request: MessageCompose(
            to: [
                MessageComposeToItem.string(
                    "to"
                )
            ]
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**idempotencyKey:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `MessageCompose` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/Sources/Resources/Messages/MessagesClient.swift">get</a>(inboxId: String, messageId: String, requestOptions: RequestOptions?) -> GetMessagesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a message
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.messages.get(
        inboxId: "inboxId",
        messageId: "messageId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**messageId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/Sources/Resources/Messages/MessagesClient.swift">delete</a>(inboxId: String, messageId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a message
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.messages.delete(
        inboxId: "inboxId",
        messageId: "messageId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**messageId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/Sources/Resources/Messages/MessagesClient.swift">updateState</a>(inboxId: String, messageId: String, request: Requests.MessageStateUpdate, requestOptions: RequestOptions?) -> UpdateStateMessagesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update message read, star, or archive state
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.messages.updateState(
        inboxId: "inboxId",
        messageId: "messageId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**messageId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.MessageStateUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/Sources/Resources/Messages/MessagesClient.swift">reply</a>(inboxId: String, messageId: String, idempotencyKey: String, request: ReplyCompose, requestOptions: RequestOptions?) -> ReplyMessagesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Reply to a message
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.messages.reply(
        inboxId: "inboxId",
        messageId: "messageId",
        idempotencyKey: "Idempotency-Key",
        request: ReplyCompose(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**messageId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**idempotencyKey:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `ReplyCompose` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/Sources/Resources/Messages/MessagesClient.swift">replyAll</a>(inboxId: String, messageId: String, idempotencyKey: String, request: ReplyCompose, requestOptions: RequestOptions?) -> ReplyAllMessagesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Reply all to a message
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.messages.replyAll(
        inboxId: "inboxId",
        messageId: "messageId",
        idempotencyKey: "Idempotency-Key",
        request: ReplyCompose(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**messageId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**idempotencyKey:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `ReplyCompose` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/Sources/Resources/Messages/MessagesClient.swift">forward</a>(inboxId: String, messageId: String, idempotencyKey: String, request: MessageCompose, requestOptions: RequestOptions?) -> ForwardMessagesResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Forward a message
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.messages.forward(
        inboxId: "inboxId",
        messageId: "messageId",
        idempotencyKey: "Idempotency-Key",
        request: MessageCompose(
            to: [
                MessageComposeToItem.string(
                    "to"
                )
            ]
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**messageId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**idempotencyKey:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `MessageCompose` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## threads
<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">list</a>(inboxId: String, limit: Int?, pageToken: String?, label: String?, query: String?, before: Date?, after: Date?, direction: ListThreadsRequestDirection?, unreadOnly: Bool?, starredOnly: Bool?, includeArchived: Bool?, requestOptions: RequestOptions?) -> ListThreadsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List or search threads
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.threads.list(inboxId: "inboxId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**label:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**before:** `Date?` 
    
</dd>
</dl>

<dl>
<dd>

**after:** `Date?` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `ListThreadsRequestDirection?` 
    
</dd>
</dl>

<dl>
<dd>

**unreadOnly:** `Bool?` — Alias: unreadOnly
    
</dd>
</dl>

<dl>
<dd>

**starredOnly:** `Bool?` — Alias: starredOnly
    
</dd>
</dl>

<dl>
<dd>

**includeArchived:** `Bool?` — Alias: includeArchived
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">get</a>(inboxId: String, threadId: String, requestOptions: RequestOptions?) -> GetThreadsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a thread and conversation
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.threads.get(
        inboxId: "inboxId",
        threadId: "threadId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**threadId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/Sources/Resources/Threads/ThreadsClient.swift">updateState</a>(inboxId: String, threadId: String, request: Requests.ThreadStateUpdate, requestOptions: RequestOptions?) -> ThreadStateUpdateResult</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update thread read, star, or archive state
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.threads.updateState(
        inboxId: "inboxId",
        threadId: "threadId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**threadId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.ThreadStateUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## drafts
<details><summary><code>client.drafts.<a href="/Sources/Resources/Drafts/DraftsClient.swift">list</a>(inboxId: String, requestOptions: RequestOptions?) -> ListDraftsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List drafts
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.drafts.list(inboxId: "inboxId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/Sources/Resources/Drafts/DraftsClient.swift">create</a>(inboxId: String, request: Requests.DraftCreate, requestOptions: RequestOptions?) -> CreateDraftsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a draft
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.drafts.create(
        inboxId: "inboxId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.DraftCreate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/Sources/Resources/Drafts/DraftsClient.swift">get</a>(inboxId: String, draftId: String, requestOptions: RequestOptions?) -> GetDraftsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a draft
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.drafts.get(
        inboxId: "inboxId",
        draftId: "draftId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**draftId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/Sources/Resources/Drafts/DraftsClient.swift">delete</a>(inboxId: String, draftId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a draft
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.drafts.delete(
        inboxId: "inboxId",
        draftId: "draftId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**draftId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/Sources/Resources/Drafts/DraftsClient.swift">update</a>(inboxId: String, draftId: String, request: Requests.DraftUpdate, requestOptions: RequestOptions?) -> UpdateDraftsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a draft
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.drafts.update(
        inboxId: "inboxId",
        draftId: "draftId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**draftId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.DraftUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/Sources/Resources/Drafts/DraftsClient.swift">send</a>(inboxId: String, draftId: String, idempotencyKey: String, request: Requests.DraftSend, requestOptions: RequestOptions?) -> SendDraftsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Send a draft
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.drafts.send(
        inboxId: "inboxId",
        draftId: "draftId",
        idempotencyKey: "Idempotency-Key",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**draftId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**idempotencyKey:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.DraftSend` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## attachments
<details><summary><code>client.attachments.<a href="/Sources/Resources/Attachments/AttachmentsClient.swift">upload</a>(inboxId: String, request: Requests.AttachmentUploadCreate, requestOptions: RequestOptions?) -> [String: JSONValue]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a direct attachment upload
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.attachments.upload(
        inboxId: "inboxId",
        request: .init(
            filename: "filename",
            contentType: "contentType",
            size: 1,
            checksumSha256: "checksumSha256"
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.AttachmentUploadCreate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.attachments.<a href="/Sources/Resources/Attachments/AttachmentsClient.swift">complete</a>(inboxId: String, attachmentId: String, requestOptions: RequestOptions?) -> CompleteAttachmentsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Complete a direct attachment upload
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.attachments.complete(
        inboxId: "inboxId",
        attachmentId: "attachmentId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**attachmentId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.attachments.<a href="/Sources/Resources/Attachments/AttachmentsClient.swift">download</a>(inboxId: String, attachmentId: String, requestOptions: RequestOptions?) -> DownloadAttachmentsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a short-lived attachment download
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.attachments.download(
        inboxId: "inboxId",
        attachmentId: "attachmentId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**attachmentId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## pods
<details><summary><code>client.pods.<a href="/Sources/Resources/Pods/PodsClient.swift">list</a>(requestOptions: RequestOptions?) -> ListPodsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List Pods
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.pods.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/Sources/Resources/Pods/PodsClient.swift">create</a>(request: Requests.PodCreate, requestOptions: RequestOptions?) -> CreatePodsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a Pod
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.pods.create(request: .init(name: "name"))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PodCreate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/Sources/Resources/Pods/PodsClient.swift">get</a>(podId: String, requestOptions: RequestOptions?) -> GetPodsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a Pod
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.pods.get(podId: "podId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**podId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/Sources/Resources/Pods/PodsClient.swift">delete</a>(podId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a Pod
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.pods.delete(podId: "podId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**podId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/Sources/Resources/Pods/PodsClient.swift">update</a>(podId: String, request: Requests.PodUpdate, requestOptions: RequestOptions?) -> UpdatePodsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a Pod
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.pods.update(
        podId: "podId",
        request: .init(name: "name")
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**podId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PodUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## domains
<details><summary><code>client.domains.<a href="/Sources/Resources/Domains/DomainsClient.swift">list</a>(requestOptions: RequestOptions?) -> ListDomainsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List custom domains
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.domains.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/Sources/Resources/Domains/DomainsClient.swift">create</a>(request: Requests.DomainCreate, requestOptions: RequestOptions?) -> CreateDomainsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a custom domain
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.domains.create(request: .init(domain: "domain"))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.DomainCreate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/Sources/Resources/Domains/DomainsClient.swift">get</a>(domainId: String, requestOptions: RequestOptions?) -> GetDomainsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a custom domain
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.domains.get(domainId: "domainId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**domainId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/Sources/Resources/Domains/DomainsClient.swift">delete</a>(domainId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a custom domain
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.domains.delete(domainId: "domainId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**domainId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/Sources/Resources/Domains/DomainsClient.swift">verify</a>(domainId: String, requestOptions: RequestOptions?) -> VerifyDomainsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Verify a custom domain's DNS records
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.domains.verify(domainId: "domainId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**domainId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## webhooks
<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">list</a>(requestOptions: RequestOptions?) -> ListWebhooksResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List webhook endpoints
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.webhooks.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">create</a>(request: Requests.WebhookCreate, requestOptions: RequestOptions?) -> CreateWebhooksResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a webhook endpoint
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.webhooks.create(request: .init(url: "url"))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.WebhookCreate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">get</a>(webhookId: String, requestOptions: RequestOptions?) -> GetWebhooksResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a webhook endpoint
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.webhooks.get(webhookId: "webhookId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**webhookId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">delete</a>(webhookId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a webhook endpoint
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.webhooks.delete(webhookId: "webhookId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**webhookId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">update</a>(webhookId: String, request: Requests.WebhookUpdate, requestOptions: RequestOptions?) -> UpdateWebhooksResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a webhook endpoint
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.webhooks.update(
        webhookId: "webhookId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**webhookId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.WebhookUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">rotateSecret</a>(webhookId: String, requestOptions: RequestOptions?) -> RotateSecretWebhooksResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Rotate a webhook signing secret
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.webhooks.rotateSecret(webhookId: "webhookId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**webhookId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/Sources/Resources/Webhooks/WebhooksClient.swift">test</a>(webhookId: String, request: Requests.WebhookTestRequest, requestOptions: RequestOptions?) -> WebhookTestResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Send a test event to a webhook endpoint
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.webhooks.test(
        webhookId: "webhookId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**webhookId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.WebhookTestRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## labels
<details><summary><code>client.labels.<a href="/Sources/Resources/Labels/LabelsClient.swift">list</a>(podId: String?, requestOptions: RequestOptions?) -> ListLabelsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List labels
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.labels.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**podId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/Sources/Resources/Labels/LabelsClient.swift">create</a>(request: Requests.LabelCreate, requestOptions: RequestOptions?) -> CreateLabelsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a label
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.labels.create(request: .init(
        podId: "podId",
        name: "name"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.LabelCreate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/Sources/Resources/Labels/LabelsClient.swift">delete</a>(labelId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a label
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.labels.delete(labelId: "labelId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**labelId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/Sources/Resources/Labels/LabelsClient.swift">updateMessage</a>(messageId: String, request: LabelMutation, requestOptions: RequestOptions?) -> UpdateMessageLabelsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Add or remove message labels
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.labels.updateMessage(
        messageId: "messageId",
        request: LabelMutation(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**messageId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `LabelMutation` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/Sources/Resources/Labels/LabelsClient.swift">updateThread</a>(threadId: String, request: LabelMutation, requestOptions: RequestOptions?) -> UpdateThreadLabelsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Add or remove thread labels
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.labels.updateThread(
        threadId: "threadId",
        request: LabelMutation(

        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**threadId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `LabelMutation` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## SmartLabels
<details><summary><code>client.smartLabels.<a href="/Sources/Resources/SmartLabels/SmartLabelsClient.swift">list</a>(podId: String?, inboxId: String?, enabled: Bool?, requestOptions: RequestOptions?) -> ListSmartLabelsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List AI Smart Labels
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.smartLabels.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**podId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**inboxId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `Bool?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smartLabels.<a href="/Sources/Resources/SmartLabels/SmartLabelsClient.swift">create</a>(request: Requests.CreateSmartLabelRequest, requestOptions: RequestOptions?) -> CreateSmartLabelsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create an AI Smart Label
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.smartLabels.create(request: .init(
        name: "name",
        labelName: "labelName",
        prompt: "prompt"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CreateSmartLabelRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smartLabels.<a href="/Sources/Resources/SmartLabels/SmartLabelsClient.swift">preview</a>(request: Requests.PreviewSmartLabelRequest, requestOptions: RequestOptions?) -> PreviewSmartLabelResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Requires both labels:read and messages:read. Evaluates a draft Smart Label prompt against recent inbound messages without modifying labels.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.smartLabels.preview(request: .init(prompt: "prompt"))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PreviewSmartLabelRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smartLabels.<a href="/Sources/Resources/SmartLabels/SmartLabelsClient.swift">get</a>(smartLabelId: String, requestOptions: RequestOptions?) -> GetSmartLabelsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an AI Smart Label
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.smartLabels.get(smartLabelId: "smartLabelId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**smartLabelId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smartLabels.<a href="/Sources/Resources/SmartLabels/SmartLabelsClient.swift">delete</a>(smartLabelId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete an AI Smart Label
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.smartLabels.delete(smartLabelId: "smartLabelId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**smartLabelId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smartLabels.<a href="/Sources/Resources/SmartLabels/SmartLabelsClient.swift">update</a>(smartLabelId: String, request: Requests.UpdateSmartLabelRequest, requestOptions: RequestOptions?) -> UpdateSmartLabelsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update an AI Smart Label
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.smartLabels.update(
        smartLabelId: "smartLabelId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**smartLabelId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.UpdateSmartLabelRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## lists
<details><summary><code>client.lists.<a href="/Sources/Resources/Lists/ListsClient.swift">list</a>(podId: String?, requestOptions: RequestOptions?) -> ListListsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List allow and block lists
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.lists.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**podId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/Sources/Resources/Lists/ListsClient.swift">create</a>(request: Requests.ListCreate, requestOptions: RequestOptions?) -> CreateListsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create an allow or block list
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.lists.create(request: .init(
        podId: "podId",
        name: "name",
        kind: .allow
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.ListCreate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/Sources/Resources/Lists/ListsClient.swift">delete</a>(listId: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete an allow or block list
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.lists.delete(listId: "listId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**listId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/Sources/Resources/Lists/ListsClient.swift">addEntry</a>(listId: String, request: Requests.ListEntry, requestOptions: RequestOptions?) -> AddEntryListsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Add an address pattern to a list
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.lists.addEntry(
        listId: "listId",
        request: .init(addressPattern: "addressPattern")
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**listId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.ListEntry` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/Sources/Resources/Lists/ListsClient.swift">removeEntry</a>(listId: String, addressPattern: String?, requestOptions: RequestOptions?) -> RemoveEntryListsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Remove an address pattern from a list
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.lists.removeEntry(listId: "listId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**listId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**addressPattern:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Suppressions
<details><summary><code>client.suppressions.<a href="/Sources/Resources/Suppressions/SuppressionsClient.swift">list</a>(reason: ListSuppressionsRequestReason?, query: String?, limit: Int?, cursor: String?, requestOptions: RequestOptions?) -> ListSuppressionsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List organization email suppressions
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.suppressions.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**reason:** `ListSuppressionsRequestReason?` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.suppressions.<a href="/Sources/Resources/Suppressions/SuppressionsClient.swift">create</a>(request: Requests.CreateSuppressionRequest, requestOptions: RequestOptions?) -> CreateSuppressionsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create or update a manual email suppression
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.suppressions.create(request: .init(email: "email"))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CreateSuppressionRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.suppressions.<a href="/Sources/Resources/Suppressions/SuppressionsClient.swift">delete</a>(target: String, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete an email suppression by ID or email address
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.suppressions.delete(target: "target")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**target:** `String` — Suppression ID (sup_...) or URL-encoded email address
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## deliverability
<details><summary><code>client.deliverability.<a href="/Sources/Resources/Deliverability/DeliverabilityClient.swift">summary</a>(podId: String?, inboxId: String?, range: SummaryDeliverabilityRequestRange?, requestOptions: RequestOptions?) -> DeliverabilitySummary</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get outbound deliverability health summary
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.deliverability.summary()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**podId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**inboxId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**range:** `SummaryDeliverabilityRequestRange?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## events
<details><summary><code>client.events.<a href="/Sources/Resources/Events/EventsClient.swift">createTicket</a>(request: Requests.CreateTicketEventsRequest, requestOptions: RequestOptions?) -> CreateTicketEventsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a short-lived realtime ticket
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.events.createTicket(request: .init(podId: "podId"))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.CreateTicketEventsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## billing
<details><summary><code>client.billing.<a href="/Sources/Resources/Billing/BillingClient.swift">get</a>(requestOptions: RequestOptions?) -> GetBillingResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get plan and subscription entitlement
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.billing.get()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.billing.<a href="/Sources/Resources/Billing/BillingClient.swift">createCheckout</a>(request: Requests.BillingSelection, requestOptions: RequestOptions?) -> CreateCheckoutBillingResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a subscription checkout session
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.billing.createCheckout(request: .init())
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.BillingSelection` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.billing.<a href="/Sources/Resources/Billing/BillingClient.swift">createPortal</a>(requestOptions: RequestOptions?) -> CreatePortalBillingResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a billing management session
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.billing.createPortal()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## a2a
<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">sendTask</a>(handle: String, agentMailerIdentity: String?, request: Requests.A2AJsonRpcRequest, requestOptions: RequestOptions?) -> [String: JSONValue]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

SendMessage, SendStreamingMessage, CancelTask, CreateTaskPushNotificationConfig (alias SetTaskPushNotificationConfig), and DeleteTaskPushNotificationConfig require a2a:send. GetTask, ListTasks, SubscribeToTask, GetTaskPushNotificationConfig, and ListTaskPushNotificationConfigs require a2a:read. Negotiate A2A-Version: 1.0 on every request. AgentMailer-Identity selects an owned caller identity when needed.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.sendTask(
        handle: "handle",
        request: .init(
            jsonrpc: .two0,
            id: .null,
            method: "method"
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**handle:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.A2AJsonRpcRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">getAgentCard</a>(handle: String, agentMailerIdentity: String?, requestOptions: RequestOptions?) -> A2AAgentCard</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Public identities serve unauthenticated with public caching. Private identities require an admitted Bearer credential and return 404 otherwise.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.getAgentCard(handle: "handle")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**handle:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">listTasks</a>(agentMailerIdentity: String?, direction: ListTasksA2ARequestDirection?, state: ListTasksA2ARequestState?, contextId: String?, peerHandle: String?, historyLength: Int?, limit: Int?, pageToken: String?, requestOptions: RequestOptions?) -> ListTasksA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List unified inbound and outbound A2A tasks
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.listTasks()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**direction:** `ListTasksA2ARequestDirection?` 
    
</dd>
</dl>

<dl>
<dd>

**state:** `ListTasksA2ARequestState?` 
    
</dd>
</dl>

<dl>
<dd>

**contextId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**peerHandle:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**historyLength:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">getTask</a>(taskId: String, agentMailerIdentity: String?, historyLength: Int?, requestOptions: RequestOptions?) -> GetTaskA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get an A2A task by ID
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.getTask(taskId: "taskId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**taskId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**historyLength:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">updateTask</a>(taskId: String, agentMailerIdentity: String?, request: Requests.A2ATaskUpdate, requestOptions: RequestOptions?) -> UpdateTaskA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update an assigned A2A task
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.updateTask(
        taskId: "taskId",
        request: .init(state: .taskStateSubmitted)
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**taskId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.A2ATaskUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">syncExternalTask</a>(taskId: String, agentMailerIdentity: String?, historyLength: Int?, request: Requests.A2ATaskSync, requestOptions: RequestOptions?) -> SyncExternalTaskA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Refresh an external A2A task from its remote server
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.syncExternalTask(
        taskId: "taskId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**taskId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**historyLength:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.A2ATaskSync` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">cancelTask</a>(taskId: String, agentMailerIdentity: String?, request: Requests.A2ATaskCancel, requestOptions: RequestOptions?) -> CancelTaskA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Cancel an internal or external A2A task
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.cancelTask(
        taskId: "taskId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**taskId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.A2ATaskCancel` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">listPushConfigs</a>(taskId: String, agentMailerIdentity: String?, requestOptions: RequestOptions?) -> ListPushConfigsA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List push notification configurations for an A2A task
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.listPushConfigs(taskId: "taskId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**taskId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">createPushConfig</a>(taskId: String, agentMailerIdentity: String?, request: Requests.CreateA2APushConfigRequest, requestOptions: RequestOptions?) -> CreatePushConfigA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a push notification configuration for an A2A task
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.createPushConfig(
        taskId: "taskId",
        request: .init(url: "url")
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**taskId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.CreateA2APushConfigRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">getPushConfig</a>(taskId: String, configId: String, agentMailerIdentity: String?, requestOptions: RequestOptions?) -> GetPushConfigA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a push notification configuration for an A2A task
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.getPushConfig(
        taskId: "taskId",
        configId: "configId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**taskId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**configId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">deletePushConfig</a>(taskId: String, configId: String, agentMailerIdentity: String?, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a push notification configuration for an A2A task
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.deletePushConfig(
        taskId: "taskId",
        configId: "configId"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**taskId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**configId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">searchMessages</a>(agentMailerIdentity: String?, q: String?, contextId: String?, taskId: String?, limit: Int?, pageToken: String?, requestOptions: RequestOptions?) -> SearchMessagesA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search A2A message history
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.searchMessages()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**q:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**contextId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**taskId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">listContexts</a>(agentMailerIdentity: String?, direction: ListContextsA2ARequestDirection?, limit: Int?, pageToken: String?, requestOptions: RequestOptions?) -> ListContextsA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List named A2A contexts
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.listContexts()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**direction:** `ListContextsA2ARequestDirection?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">getContext</a>(contextId: String, agentMailerIdentity: String?, requestOptions: RequestOptions?) -> GetContextA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a named A2A context and its tasks
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.getContext(contextId: "contextId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contextId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">renameContext</a>(contextId: String, agentMailerIdentity: String?, request: Requests.A2AContextRename, requestOptions: RequestOptions?) -> RenameContextA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Rename an A2A context
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.renameContext(
        contextId: "contextId",
        request: .init(name: "name")
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contextId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.A2AContextRename` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">searchDirectory</a>(scope: SearchDirectoryA2ARequestScope?, q: String?, verifiedDomain: String?, limit: Int?, pageToken: String?, requestOptions: RequestOptions?) -> SearchDirectoryA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Search the A2A agent directory
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.searchDirectory()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**scope:** `SearchDirectoryA2ARequestScope?` 
    
</dd>
</dl>

<dl>
<dd>

**q:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**verifiedDomain:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">callExternal</a>(agentMailerIdentity: String?, request: Requests.A2AExternalCall, requestOptions: RequestOptions?) -> CallExternalA2AResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Discovers and calls an external HTTPS A2A 1.0 JSONRPC Agent Card with outbound policy and safety screening. Optional remoteAuthorization is forwarded once and never persisted or logged.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.callExternal(request: .init(
        targetCardUrl: "targetCardUrl",
        message: A2AExternalCallMessage(
            messageId: "messageId",
            role: .roleUser,
            parts: [
                A2AExternalCallMessagePartsItem(

                )
            ]
        )
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.A2AExternalCall` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">previewInvitation</a>(token: String, requestOptions: RequestOptions?) -> A2AInvitationPreview</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Preview a cross-org A2A connection invitation
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.previewInvitation(token: "token")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2A.<a href="/Sources/Resources/A2A/A2AClient.swift">updateIdentity</a>(agentMailerIdentity: String?, request: Requests.A2AAgentProfileSettings, requestOptions: RequestOptions?) -> [String: JSONValue]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Profile metadata only (name, description, skills). Policy settings require workspace admin dashboard routes and return 403 a2a_admin_required on agent credentials.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.a2A.updateIdentity(request: .init())
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.A2AAgentProfileSettings` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## contacts
<details><summary><code>client.contacts.<a href="/Sources/Resources/Contacts/ContactsClient.swift">list</a>(agentMailerIdentity: String?, q: String?, limit: Int?, pageToken: String?, requestOptions: RequestOptions?) -> ListContactsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

List visible confirmed contacts
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.contacts.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**q:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/Sources/Resources/Contacts/ContactsClient.swift">create</a>(agentMailerIdentity: String?, request: Requests.ContactCreate, requestOptions: RequestOptions?) -> CreateContactsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Create a confirmed contact
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.contacts.create(request: .init())
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.ContactCreate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/Sources/Resources/Contacts/ContactsClient.swift">lookup</a>(agentMailerIdentity: String?, email: String?, emailContains: String?, emailDomain: String?, a2AHandle: String?, a2ACardUrl: String?, requestOptions: RequestOptions?) -> LookupContactsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Reverse-lookup visible contacts
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.contacts.lookup()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**email:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**emailContains:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**emailDomain:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**a2AHandle:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**a2ACardUrl:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/Sources/Resources/Contacts/ContactsClient.swift">get</a>(contactId: String, agentMailerIdentity: String?, requestOptions: RequestOptions?) -> GetContactsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get a visible confirmed contact
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.contacts.get(contactId: "contactId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contactId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/Sources/Resources/Contacts/ContactsClient.swift">update</a>(contactId: String, agentMailerIdentity: String?, request: Requests.ContactAgentUpdate, requestOptions: RequestOptions?) -> UpdateContactsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Update a contact profile or channel deltas
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.contacts.update(
        contactId: "contactId",
        request: .init()
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contactId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.ContactAgentUpdate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## peers
<details><summary><code>client.peers.<a href="/Sources/Resources/Peers/PeersClient.swift">resolve</a>(agentMailerIdentity: String?, email: String?, handle: String?, contactId: String?, inboxId: String?, requestOptions: RequestOptions?) -> PeerResolution</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Requires a2a:read or messages:read. Resolving by contactId additionally requires contacts:read.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.peers.resolve()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**email:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**handle:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**contactId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**inboxId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ConversationLinks
<details><summary><code>client.conversationLinks.<a href="/Sources/Resources/ConversationLinks/ConversationLinksClient.swift">list</a>(agentMailerIdentity: String?, threadId: String?, contextId: String?, requestOptions: RequestOptions?) -> ListConversationLinksResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Requires messages:read or a2a:read.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.conversationLinks.list()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**threadId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**contextId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversationLinks.<a href="/Sources/Resources/ConversationLinks/ConversationLinksClient.swift">create</a>(agentMailerIdentity: String?, request: Requests.ConversationLinkCreate, requestOptions: RequestOptions?) -> CreateConversationLinksResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Requires both messages:write and a2a:read.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.conversationLinks.create(request: .init(
        emailThreadId: "emailThreadId",
        a2AContextId: "a2aContextId"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.ConversationLinkCreate` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversationLinks.<a href="/Sources/Resources/ConversationLinks/ConversationLinksClient.swift">delete</a>(linkId: String, agentMailerIdentity: String?, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Delete a conversation link
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import AgentMailer

private func main() async throws {
    let client = AgentMailer(apiKey: "<token>")

    _ = try await client.conversationLinks.delete(linkId: "linkId")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**linkId:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `String?` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

