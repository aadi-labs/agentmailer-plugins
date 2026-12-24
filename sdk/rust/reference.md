# Reference
## agent
<details><summary><code>client.agent.<a href="/src/api/resources/agent/client.rs">bootstrap</a>(request: BootstrapRequest) -> Result&lt;BootstrapResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .agent
        .bootstrap(
            &BootstrapRequest {
                ..Default::default()
            },
            Some(RequestOptions::new().additional_header("Idempotency-Key", "Idempotency-Key")),
        )
        .await;
}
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

**requested_local_part:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**pod_name:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agent.<a href="/src/api/resources/agent/client.rs">sign_up</a>(request: SignUpAgentRequest) -> Result&lt;SignUpAgentResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .agent
        .sign_up(
            &SignUpAgentRequest {
                human_email: "human_email".to_string(),
                username: "username".to_string(),
            },
            None,
        )
        .await;
}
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

**human_email:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**username:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## inboxes
<details><summary><code>client.inboxes.<a href="/src/api/resources/inboxes/client.rs">list</a>(limit: Option&lt;Option&lt;i64&gt;&gt;, page_token: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;ListInboxesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .inboxes
        .list(
            &InboxesListQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**limit:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/src/api/resources/inboxes/client.rs">create</a>(request: InboxCreate) -> Result&lt;CreateInboxesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .inboxes
        .create(
            &InboxCreate {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**username:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**pod_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**domain_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**client_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**display_name:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Option<std::collections::HashMap<String, InboxCreateMetadataValue>>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/src/api/resources/inboxes/client.rs">get</a>(inbox_id: String) -> Result&lt;GetInboxesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.inboxes.get(&"inboxId".to_string(), None).await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/src/api/resources/inboxes/client.rs">delete</a>(inbox_id: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.inboxes.delete(&"inboxId".to_string(), None).await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/src/api/resources/inboxes/client.rs">update</a>(inbox_id: String, request: InboxUpdate) -> Result&lt;UpdateInboxesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .inboxes
        .update(
            &"inboxId".to_string(),
            &InboxUpdate {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**display_name:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**client_id:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Option<Option<std::collections::HashMap<String, Option<InboxUpdateMetadataValue>>>>` 
    
</dd>
</dl>

<dl>
<dd>

**signature_enabled:** `Option<bool>` 
    
</dd>
</dl>

<dl>
<dd>

**signature_text:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**signature_html:** `Option<Option<String>>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/src/api/resources/inboxes/client.rs">issue_credentials</a>(inbox_id: String) -> Result&lt;IssueCredentialsInboxesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .inboxes
        .issue_credentials(&"inboxId".to_string(), None)
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## messages
<details><summary><code>client.messages.<a href="/src/api/resources/messages/client.rs">list</a>(inbox_id: String, limit: Option&lt;Option&lt;i64&gt;&gt;, page_token: Option&lt;Option&lt;String&gt;&gt;, thread_id: Option&lt;Option&lt;String&gt;&gt;, label: Option&lt;Option&lt;String&gt;&gt;, query: Option&lt;Option&lt;String&gt;&gt;, before: Option&lt;Option&lt;String&gt;&gt;, after: Option&lt;Option&lt;String&gt;&gt;, direction: Option&lt;Option&lt;ListMessagesRequestDirection&gt;&gt;, unread_only: Option&lt;Option&lt;bool&gt;&gt;, starred_only: Option&lt;Option&lt;bool&gt;&gt;, include_archived: Option&lt;Option&lt;bool&gt;&gt;) -> Result&lt;ListMessagesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .messages
        .list(
            &"inboxId".to_string(),
            &MessagesListQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**thread_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**label:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**before:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**after:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `Option<ListMessagesRequestDirection>` 
    
</dd>
</dl>

<dl>
<dd>

**unread_only:** `Option<bool>` — Alias: unreadOnly
    
</dd>
</dl>

<dl>
<dd>

**starred_only:** `Option<bool>` — Alias: starredOnly
    
</dd>
</dl>

<dl>
<dd>

**include_archived:** `Option<bool>` — Alias: includeArchived
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/src/api/resources/messages/client.rs">send</a>(inbox_id: String, request: MessageCompose) -> Result&lt;SendMessagesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .messages
        .send(
            &"inboxId".to_string(),
            &MessageCompose {
                to: vec![MessageComposeToItem::String("to".to_string())],
                ..Default::default()
            },
            Some(RequestOptions::new().additional_header("Idempotency-Key", "Idempotency-Key")),
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/src/api/resources/messages/client.rs">get</a>(inbox_id: String, message_id: String) -> Result&lt;GetMessagesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .messages
        .get(&"inboxId".to_string(), &"messageId".to_string(), None)
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/src/api/resources/messages/client.rs">delete</a>(inbox_id: String, message_id: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .messages
        .delete(&"inboxId".to_string(), &"messageId".to_string(), None)
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/src/api/resources/messages/client.rs">update_state</a>(inbox_id: String, message_id: String, request: MessageStateUpdate) -> Result&lt;UpdateStateMessagesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .messages
        .update_state(
            &"inboxId".to_string(),
            &"messageId".to_string(),
            &MessageStateUpdate {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**is_read:** `Option<bool>` 
    
</dd>
</dl>

<dl>
<dd>

**is_starred:** `Option<bool>` 
    
</dd>
</dl>

<dl>
<dd>

**archived:** `Option<bool>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/src/api/resources/messages/client.rs">reply</a>(inbox_id: String, message_id: String, request: ReplyCompose) -> Result&lt;ReplyMessagesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .messages
        .reply(
            &"inboxId".to_string(),
            &"messageId".to_string(),
            &ReplyCompose {
                ..Default::default()
            },
            Some(RequestOptions::new().additional_header("Idempotency-Key", "Idempotency-Key")),
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/src/api/resources/messages/client.rs">reply_all</a>(inbox_id: String, message_id: String, request: ReplyCompose) -> Result&lt;ReplyAllMessagesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .messages
        .reply_all(
            &"inboxId".to_string(),
            &"messageId".to_string(),
            &ReplyCompose {
                ..Default::default()
            },
            Some(RequestOptions::new().additional_header("Idempotency-Key", "Idempotency-Key")),
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/src/api/resources/messages/client.rs">forward</a>(inbox_id: String, message_id: String, request: MessageCompose) -> Result&lt;ForwardMessagesResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .messages
        .forward(
            &"inboxId".to_string(),
            &"messageId".to_string(),
            &MessageCompose {
                to: vec![MessageComposeToItem::String("to".to_string())],
                ..Default::default()
            },
            Some(RequestOptions::new().additional_header("Idempotency-Key", "Idempotency-Key")),
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## threads
<details><summary><code>client.threads.<a href="/src/api/resources/threads/client.rs">list</a>(inbox_id: String, limit: Option&lt;Option&lt;i64&gt;&gt;, page_token: Option&lt;Option&lt;String&gt;&gt;, label: Option&lt;Option&lt;String&gt;&gt;, query: Option&lt;Option&lt;String&gt;&gt;, before: Option&lt;Option&lt;String&gt;&gt;, after: Option&lt;Option&lt;String&gt;&gt;, direction: Option&lt;Option&lt;ListThreadsRequestDirection&gt;&gt;, unread_only: Option&lt;Option&lt;bool&gt;&gt;, starred_only: Option&lt;Option&lt;bool&gt;&gt;, include_archived: Option&lt;Option&lt;bool&gt;&gt;) -> Result&lt;ListThreadsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .threads
        .list(
            &"inboxId".to_string(),
            &ThreadsListQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**label:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**before:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**after:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `Option<ListThreadsRequestDirection>` 
    
</dd>
</dl>

<dl>
<dd>

**unread_only:** `Option<bool>` — Alias: unreadOnly
    
</dd>
</dl>

<dl>
<dd>

**starred_only:** `Option<bool>` — Alias: starredOnly
    
</dd>
</dl>

<dl>
<dd>

**include_archived:** `Option<bool>` — Alias: includeArchived
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/src/api/resources/threads/client.rs">get</a>(inbox_id: String, thread_id: String) -> Result&lt;GetThreadsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .threads
        .get(&"inboxId".to_string(), &"threadId".to_string(), None)
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**thread_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/src/api/resources/threads/client.rs">update_state</a>(inbox_id: String, thread_id: String, request: ThreadStateUpdate) -> Result&lt;ThreadStateUpdateResult, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .threads
        .update_state(
            &"inboxId".to_string(),
            &"threadId".to_string(),
            &ThreadStateUpdate {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**thread_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**is_read:** `Option<bool>` 
    
</dd>
</dl>

<dl>
<dd>

**is_starred:** `Option<bool>` 
    
</dd>
</dl>

<dl>
<dd>

**archived:** `Option<bool>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## drafts
<details><summary><code>client.drafts.<a href="/src/api/resources/drafts/client.rs">list</a>(inbox_id: String) -> Result&lt;ListDraftsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.drafts.list(&"inboxId".to_string(), None).await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/src/api/resources/drafts/client.rs">create</a>(inbox_id: String, request: DraftCreate) -> Result&lt;CreateDraftsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .drafts
        .create(
            &"inboxId".to_string(),
            &DraftCreate {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**to:** `Option<Vec<DraftCreateToItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**cc:** `Option<Vec<DraftCreateCcItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**bcc:** `Option<Vec<DraftCreateBccItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to:** `Option<Vec<DraftCreateReplyToItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**subject:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**text:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**html:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**headers:** `Option<std::collections::HashMap<String, String>>` 
    
</dd>
</dl>

<dl>
<dd>

**attachments:** `Option<Vec<DraftCreateAttachmentsItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to_message_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**forward_message_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**send_at:** `Option<Option<String>>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/src/api/resources/drafts/client.rs">get</a>(inbox_id: String, draft_id: String) -> Result&lt;GetDraftsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .drafts
        .get(&"inboxId".to_string(), &"draftId".to_string(), None)
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**draft_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/src/api/resources/drafts/client.rs">delete</a>(inbox_id: String, draft_id: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .drafts
        .delete(&"inboxId".to_string(), &"draftId".to_string(), None)
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**draft_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/src/api/resources/drafts/client.rs">update</a>(inbox_id: String, draft_id: String, request: DraftUpdate) -> Result&lt;UpdateDraftsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .drafts
        .update(
            &"inboxId".to_string(),
            &"draftId".to_string(),
            &DraftUpdate {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**draft_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**to:** `Option<Vec<DraftUpdateToItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**cc:** `Option<Vec<DraftUpdateCcItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**bcc:** `Option<Vec<DraftUpdateBccItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to:** `Option<Vec<DraftUpdateReplyToItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**subject:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**text:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**html:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**headers:** `Option<std::collections::HashMap<String, String>>` 
    
</dd>
</dl>

<dl>
<dd>

**attachments:** `Option<Vec<DraftUpdateAttachmentsItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to_message_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**forward_message_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**send_at:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**expected_version:** `Option<i64>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/src/api/resources/drafts/client.rs">send</a>(inbox_id: String, draft_id: String, request: DraftSend) -> Result&lt;SendDraftsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .drafts
        .send(
            &"inboxId".to_string(),
            &"draftId".to_string(),
            &DraftSend {
                ..Default::default()
            },
            Some(RequestOptions::new().additional_header("Idempotency-Key", "Idempotency-Key")),
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**draft_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**expected_version:** `Option<i64>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## attachments
<details><summary><code>client.attachments.<a href="/src/api/resources/attachments/client.rs">upload</a>(inbox_id: String, request: AttachmentUploadCreate) -> Result&lt;std::collections::HashMap&lt;String, serde_json::Value&gt;, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .attachments
        .upload(
            &"inboxId".to_string(),
            &AttachmentUploadCreate {
                filename: "filename".to_string(),
                content_type: "contentType".to_string(),
                size: 1,
                checksum_sha256: "checksumSha256".to_string(),
            },
            None,
        )
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**filename:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**content_type:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**size:** `i64` 
    
</dd>
</dl>

<dl>
<dd>

**checksum_sha256:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.attachments.<a href="/src/api/resources/attachments/client.rs">complete</a>(inbox_id: String, attachment_id: String) -> Result&lt;CompleteAttachmentsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .attachments
        .complete(&"inboxId".to_string(), &"attachmentId".to_string(), None)
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**attachment_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.attachments.<a href="/src/api/resources/attachments/client.rs">download</a>(inbox_id: String, attachment_id: String) -> Result&lt;DownloadAttachmentsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .attachments
        .download(&"inboxId".to_string(), &"attachmentId".to_string(), None)
        .await;
}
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**attachment_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## pods
<details><summary><code>client.pods.<a href="/src/api/resources/pods/client.rs">list</a>() -> Result&lt;ListPodsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.pods.list(None).await;
}
```
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/src/api/resources/pods/client.rs">create</a>(request: PodCreate) -> Result&lt;CreatePodsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .pods
        .create(
            &PodCreate {
                name: "name".to_string(),
            },
            None,
        )
        .await;
}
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

**name:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/src/api/resources/pods/client.rs">get</a>(pod_id: String) -> Result&lt;GetPodsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.pods.get(&"podId".to_string(), None).await;
}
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

**pod_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/src/api/resources/pods/client.rs">delete</a>(pod_id: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.pods.delete(&"podId".to_string(), None).await;
}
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

**pod_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/src/api/resources/pods/client.rs">update</a>(pod_id: String, request: PodUpdate) -> Result&lt;UpdatePodsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .pods
        .update(
            &"podId".to_string(),
            &PodUpdate {
                name: "name".to_string(),
            },
            None,
        )
        .await;
}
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

**pod_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## domains
<details><summary><code>client.domains.<a href="/src/api/resources/domains/client.rs">list</a>() -> Result&lt;ListDomainsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.domains.list(None).await;
}
```
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/src/api/resources/domains/client.rs">create</a>(request: DomainCreate) -> Result&lt;CreateDomainsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .domains
        .create(
            &DomainCreate {
                domain: "domain".to_string(),
                pod_id: None,
            },
            None,
        )
        .await;
}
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

**domain:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**pod_id:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/src/api/resources/domains/client.rs">get</a>(domain_id: String) -> Result&lt;GetDomainsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.domains.get(&"domainId".to_string(), None).await;
}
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

**domain_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/src/api/resources/domains/client.rs">delete</a>(domain_id: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.domains.delete(&"domainId".to_string(), None).await;
}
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

**domain_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/src/api/resources/domains/client.rs">verify</a>(domain_id: String) -> Result&lt;VerifyDomainsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.domains.verify(&"domainId".to_string(), None).await;
}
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

**domain_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## webhooks
<details><summary><code>client.webhooks.<a href="/src/api/resources/webhooks/client.rs">list</a>() -> Result&lt;ListWebhooksResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.webhooks.list(None).await;
}
```
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/src/api/resources/webhooks/client.rs">create</a>(request: WebhookCreate) -> Result&lt;CreateWebhooksResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .webhooks
        .create(
            &WebhookCreate {
                url: "url".to_string(),
                pod_id: None,
                inbox_id: None,
                event_types: None,
                description: None,
            },
            None,
        )
        .await;
}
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

**url:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**pod_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**event_types:** `Option<Vec<WebhookCreateEventTypesItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/src/api/resources/webhooks/client.rs">get</a>(webhook_id: String) -> Result&lt;GetWebhooksResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.webhooks.get(&"webhookId".to_string(), None).await;
}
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

**webhook_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/src/api/resources/webhooks/client.rs">delete</a>(webhook_id: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.webhooks.delete(&"webhookId".to_string(), None).await;
}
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

**webhook_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/src/api/resources/webhooks/client.rs">update</a>(webhook_id: String, request: WebhookUpdate) -> Result&lt;UpdateWebhooksResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .webhooks
        .update(
            &"webhookId".to_string(),
            &WebhookUpdate {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**webhook_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**url:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**event_types:** `Option<Vec<WebhookUpdateEventTypesItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `Option<bool>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/src/api/resources/webhooks/client.rs">rotate_secret</a>(webhook_id: String) -> Result&lt;RotateSecretWebhooksResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .webhooks
        .rotate_secret(&"webhookId".to_string(), None)
        .await;
}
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

**webhook_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/src/api/resources/webhooks/client.rs">test</a>(webhook_id: String, request: WebhookTestRequest) -> Result&lt;WebhookTestResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .webhooks
        .test(
            &"webhookId".to_string(),
            &WebhookTestRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**webhook_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**event_type:** `Option<WebhookTestRequestEventType>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## labels
<details><summary><code>client.labels.<a href="/src/api/resources/labels/client.rs">list</a>(pod_id: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;ListLabelsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .labels
        .list(
            &LabelsListQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**pod_id:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/src/api/resources/labels/client.rs">create</a>(request: LabelCreate) -> Result&lt;CreateLabelsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .labels
        .create(
            &LabelCreate {
                pod_id: "podId".to_string(),
                name: "name".to_string(),
                color: None,
            },
            None,
        )
        .await;
}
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

**pod_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**color:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/src/api/resources/labels/client.rs">delete</a>(label_id: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.labels.delete(&"labelId".to_string(), None).await;
}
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

**label_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/src/api/resources/labels/client.rs">update_message</a>(message_id: String, request: LabelMutation) -> Result&lt;UpdateMessageLabelsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .labels
        .update_message(
            &"messageId".to_string(),
            &LabelMutation {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**message_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/src/api/resources/labels/client.rs">update_thread</a>(thread_id: String, request: LabelMutation) -> Result&lt;UpdateThreadLabelsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .labels
        .update_thread(
            &"threadId".to_string(),
            &LabelMutation {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**thread_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## SmartLabels
<details><summary><code>client.smart_labels.<a href="/src/api/resources/smart_labels/client.rs">list</a>(pod_id: Option&lt;Option&lt;String&gt;&gt;, inbox_id: Option&lt;Option&lt;String&gt;&gt;, enabled: Option&lt;Option&lt;bool&gt;&gt;) -> Result&lt;ListSmartLabelsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .smart_labels
        .list(
            &SmartLabelsListQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**pod_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `Option<bool>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="/src/api/resources/smart_labels/client.rs">create</a>(request: CreateSmartLabelRequest) -> Result&lt;CreateSmartLabelsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .smart_labels
        .create(
            &CreateSmartLabelRequest {
                name: "name".to_string(),
                label_name: "labelName".to_string(),
                prompt: "prompt".to_string(),
                pod_id: None,
                inbox_id: None,
                color: None,
                min_confidence: None,
                enabled: None,
            },
            None,
        )
        .await;
}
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

**pod_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**label_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**color:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**prompt:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_confidence:** `Option<f64>` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `Option<bool>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="/src/api/resources/smart_labels/client.rs">preview</a>(request: PreviewSmartLabelRequest) -> Result&lt;PreviewSmartLabelResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .smart_labels
        .preview(
            &PreviewSmartLabelRequest {
                prompt: "prompt".to_string(),
                min_confidence: None,
                pod_id: None,
                inbox_id: None,
                limit: None,
            },
            None,
        )
        .await;
}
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

**prompt:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_confidence:** `Option<f64>` 
    
</dd>
</dl>

<dl>
<dd>

**pod_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Option<i64>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="/src/api/resources/smart_labels/client.rs">get</a>(smart_label_id: String) -> Result&lt;GetSmartLabelsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .smart_labels
        .get(&"smartLabelId".to_string(), None)
        .await;
}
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

**smart_label_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="/src/api/resources/smart_labels/client.rs">delete</a>(smart_label_id: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .smart_labels
        .delete(&"smartLabelId".to_string(), None)
        .await;
}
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

**smart_label_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="/src/api/resources/smart_labels/client.rs">update</a>(smart_label_id: String, request: UpdateSmartLabelRequest) -> Result&lt;UpdateSmartLabelsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .smart_labels
        .update(
            &"smartLabelId".to_string(),
            &UpdateSmartLabelRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**smart_label_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**label_name:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**color:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**prompt:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**min_confidence:** `Option<f64>` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `Option<bool>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## lists
<details><summary><code>client.lists.<a href="/src/api/resources/lists/client.rs">list</a>(pod_id: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;ListListsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .lists
        .list(
            &ListsListQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**pod_id:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/src/api/resources/lists/client.rs">create</a>(request: ListCreate) -> Result&lt;CreateListsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .lists
        .create(
            &ListCreate {
                pod_id: "podId".to_string(),
                name: "name".to_string(),
                kind: ListCreateKind::Allow,
            },
            None,
        )
        .await;
}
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

**pod_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**kind:** `ListCreateKind` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/src/api/resources/lists/client.rs">delete</a>(list_id: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.lists.delete(&"listId".to_string(), None).await;
}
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

**list_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/src/api/resources/lists/client.rs">add_entry</a>(list_id: String, request: ListEntry) -> Result&lt;AddEntryListsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .lists
        .add_entry(
            &"listId".to_string(),
            &ListEntry {
                address_pattern: "addressPattern".to_string(),
                note: None,
            },
            None,
        )
        .await;
}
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

**list_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**address_pattern:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**note:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/src/api/resources/lists/client.rs">remove_entry</a>(list_id: String, address_pattern: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;RemoveEntryListsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .lists
        .remove_entry(
            &"listId".to_string(),
            &RemoveEntryQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**list_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**address_pattern:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Suppressions
<details><summary><code>client.suppressions.<a href="/src/api/resources/suppressions/client.rs">list</a>(reason: Option&lt;Option&lt;ListSuppressionsRequestReason&gt;&gt;, query: Option&lt;Option&lt;String&gt;&gt;, limit: Option&lt;Option&lt;i64&gt;&gt;, cursor: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;ListSuppressionsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .suppressions
        .list(
            &SuppressionsListQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**reason:** `Option<ListSuppressionsRequestReason>` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.suppressions.<a href="/src/api/resources/suppressions/client.rs">create</a>(request: CreateSuppressionRequest) -> Result&lt;CreateSuppressionsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .suppressions
        .create(
            &CreateSuppressionRequest {
                email: "email".to_string(),
                reason: None,
                note: None,
            },
            None,
        )
        .await;
}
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

**email:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**reason:** `Option<CreateSuppressionRequestReason>` 
    
</dd>
</dl>

<dl>
<dd>

**note:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.suppressions.<a href="/src/api/resources/suppressions/client.rs">delete</a>(target: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .suppressions
        .delete(&"target".to_string(), None)
        .await;
}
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
</dd>
</dl>


</dd>
</dl>
</details>

## deliverability
<details><summary><code>client.deliverability.<a href="/src/api/resources/deliverability/client.rs">summary</a>(pod_id: Option&lt;Option&lt;String&gt;&gt;, inbox_id: Option&lt;Option&lt;String&gt;&gt;, range: Option&lt;Option&lt;SummaryDeliverabilityRequestRange&gt;&gt;) -> Result&lt;DeliverabilitySummary, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .deliverability
        .summary(
            &SummaryQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**pod_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**range:** `Option<SummaryDeliverabilityRequestRange>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## events
<details><summary><code>client.events.<a href="/src/api/resources/events/client.rs">create_ticket</a>(request: CreateTicketEventsRequest) -> Result&lt;CreateTicketEventsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .events
        .create_ticket(
            &CreateTicketEventsRequest {
                pod_id: "podId".to_string(),
            },
            None,
        )
        .await;
}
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

**pod_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## billing
<details><summary><code>client.billing.<a href="/src/api/resources/billing/client.rs">get</a>() -> Result&lt;GetBillingResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.billing.get(None).await;
}
```
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.billing.<a href="/src/api/resources/billing/client.rs">create_checkout</a>(request: BillingSelection) -> Result&lt;CreateCheckoutBillingResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .billing
        .create_checkout(
            &BillingSelection {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**inboxes:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**monthly_messages:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**custom_domains:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**interval:** `Option<BillingSelectionInterval>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.billing.<a href="/src/api/resources/billing/client.rs">create_portal</a>() -> Result&lt;CreatePortalBillingResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.billing.create_portal(None).await;
}
```
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## a2a
<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">send_task</a>(handle: String, request: A2AJsonRpcRequest) -> Result&lt;std::collections::HashMap&lt;String, serde_json::Value&gt;, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .send_task(
            &"handle".to_string(),
            &A2AJsonRpcRequest {
                jsonrpc: A2AJsonRpcRequestJsonrpc::Two0,
                method: "method".to_string(),
                id: None,
                params: None,
            },
            Some(RequestOptions::new().additional_header("A2A-Version", "1.0")),
        )
        .await;
}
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

**jsonrpc:** `A2AJsonRpcRequestJsonrpc` 
    
</dd>
</dl>

<dl>
<dd>

**id:** `Option<A2AJsonRpcRequestId>` 
    
</dd>
</dl>

<dl>
<dd>

**method:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**params:** `Option<std::collections::HashMap<String, serde_json::Value>>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">get_agent_card</a>(handle: String) -> Result&lt;A2AAgentCard, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.a2a.get_agent_card(&"handle".to_string(), None).await;
}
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
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">list_tasks</a>(direction: Option&lt;Option&lt;ListTasksA2ARequestDirection&gt;&gt;, state: Option&lt;Option&lt;ListTasksA2ARequestState&gt;&gt;, context_id: Option&lt;Option&lt;String&gt;&gt;, peer_handle: Option&lt;Option&lt;String&gt;&gt;, history_length: Option&lt;Option&lt;i64&gt;&gt;, limit: Option&lt;Option&lt;i64&gt;&gt;, page_token: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;ListTasksA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .list_tasks(
            &ListTasksQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**direction:** `Option<ListTasksA2ARequestDirection>` 
    
</dd>
</dl>

<dl>
<dd>

**state:** `Option<ListTasksA2ARequestState>` 
    
</dd>
</dl>

<dl>
<dd>

**context_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**peer_handle:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**history_length:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">get_task</a>(task_id: String, history_length: Option&lt;Option&lt;i64&gt;&gt;) -> Result&lt;GetTaskA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .get_task(
            &"taskId".to_string(),
            &GetTaskQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**task_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**history_length:** `Option<i64>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">update_task</a>(task_id: String, request: A2ATaskUpdate) -> Result&lt;UpdateTaskA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .update_task(
            &"taskId".to_string(),
            &A2ATaskUpdate {
                state: A2ATaskUpdateState::TaskStateSubmitted,
                message: None,
                artifacts: None,
            },
            None,
        )
        .await;
}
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

**task_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**state:** `A2ATaskUpdateState` 
    
</dd>
</dl>

<dl>
<dd>

**message:** `Option<A2ATaskUpdateMessage>` 
    
</dd>
</dl>

<dl>
<dd>

**artifacts:** `Option<Vec<A2ATaskUpdateArtifactsItem>>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">sync_external_task</a>(task_id: String, request: A2ATaskSync, history_length: Option&lt;Option&lt;i64&gt;&gt;) -> Result&lt;SyncExternalTaskA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .sync_external_task(
            &"taskId".to_string(),
            &A2ATaskSync {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**task_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**remote_authorization:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**history_length:** `Option<i64>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">cancel_task</a>(task_id: String, request: A2ATaskCancel) -> Result&lt;CancelTaskA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .cancel_task(
            &"taskId".to_string(),
            &A2ATaskCancel {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**task_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**remote_authorization:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">list_push_configs</a>(task_id: String) -> Result&lt;ListPushConfigsA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .list_push_configs(&"taskId".to_string(), None)
        .await;
}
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

**task_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">create_push_config</a>(task_id: String, request: CreateA2APushConfigRequest) -> Result&lt;CreatePushConfigA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .create_push_config(
            &"taskId".to_string(),
            &CreateA2APushConfigRequest {
                url: "url".to_string(),
                id: None,
                token: None,
                authentication: None,
            },
            None,
        )
        .await;
}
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

**task_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**url:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**token:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**authentication:** `Option<CreateA2APushConfigRequestAuthentication>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">get_push_config</a>(task_id: String, config_id: String) -> Result&lt;GetPushConfigA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .get_push_config(&"taskId".to_string(), &"configId".to_string(), None)
        .await;
}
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

**task_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**config_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">delete_push_config</a>(task_id: String, config_id: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .delete_push_config(&"taskId".to_string(), &"configId".to_string(), None)
        .await;
}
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

**task_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**config_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">search_messages</a>(q: Option&lt;Option&lt;String&gt;&gt;, context_id: Option&lt;Option&lt;String&gt;&gt;, task_id: Option&lt;Option&lt;String&gt;&gt;, limit: Option&lt;Option&lt;i64&gt;&gt;, page_token: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;SearchMessagesA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .search_messages(
            &SearchMessagesQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**q:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**context_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**task_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">list_contexts</a>(direction: Option&lt;Option&lt;ListContextsA2ARequestDirection&gt;&gt;, limit: Option&lt;Option&lt;i64&gt;&gt;, page_token: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;ListContextsA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .list_contexts(
            &ListContextsQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**direction:** `Option<ListContextsA2ARequestDirection>` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">get_context</a>(context_id: String) -> Result&lt;GetContextA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.a2a.get_context(&"contextId".to_string(), None).await;
}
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

**context_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">rename_context</a>(context_id: String, request: A2AContextRename) -> Result&lt;RenameContextA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .rename_context(
            &"contextId".to_string(),
            &A2AContextRename {
                name: "name".to_string(),
            },
            None,
        )
        .await;
}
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

**context_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">search_directory</a>(scope: Option&lt;Option&lt;SearchDirectoryA2ARequestScope&gt;&gt;, q: Option&lt;Option&lt;String&gt;&gt;, verified_domain: Option&lt;Option&lt;String&gt;&gt;, limit: Option&lt;Option&lt;i64&gt;&gt;, page_token: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;SearchDirectoryA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .search_directory(
            &SearchDirectoryQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**scope:** `Option<SearchDirectoryA2ARequestScope>` 
    
</dd>
</dl>

<dl>
<dd>

**q:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**verified_domain:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">call_external</a>(request: A2AExternalCall) -> Result&lt;CallExternalA2AResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .call_external(
            &A2AExternalCall {
                target_card_url: "targetCardUrl".to_string(),
                message: A2AExternalCallMessage {
                    message_id: "messageId".to_string(),
                    context_id: None,
                    task_id: None,
                    role: A2AExternalCallMessageRole::RoleUser,
                    parts: vec![A2AExternalCallMessagePartsItem {
                        ..Default::default()
                    }],
                    metadata: None,
                    extensions: None,
                    reference_task_ids: None,
                },
                context_id: None,
                metadata: None,
                remote_authorization: None,
            },
            None,
        )
        .await;
}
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

**target_card_url:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**message:** `A2AExternalCallMessage` 
    
</dd>
</dl>

<dl>
<dd>

**context_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Option<std::collections::HashMap<String, Option<A2AExternalCallSchema0>>>` 
    
</dd>
</dl>

<dl>
<dd>

**remote_authorization:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">preview_invitation</a>(token: String) -> Result&lt;A2AInvitationPreview, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .preview_invitation(&"token".to_string(), None)
        .await;
}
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
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/src/api/resources/a2a/client.rs">update_identity</a>(request: A2AAgentProfileSettings) -> Result&lt;std::collections::HashMap&lt;String, serde_json::Value&gt;, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .a2a
        .update_identity(
            &A2AAgentProfileSettings {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**name:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**skills:** `Option<Vec<A2AAgentProfileSettingsSkillsItem>>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## contacts
<details><summary><code>client.contacts.<a href="/src/api/resources/contacts/client.rs">list</a>(q: Option&lt;Option&lt;String&gt;&gt;, limit: Option&lt;Option&lt;i64&gt;&gt;, page_token: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;ListContactsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .contacts
        .list(
            &ContactsListQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**q:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Option<i64>` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/src/api/resources/contacts/client.rs">create</a>(request: ContactCreate) -> Result&lt;CreateContactsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .contacts
        .create(
            &ContactCreate {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**given_name:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**family_name:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**company_name:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**preferred_name:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**notes:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**channels:** `Option<Vec<ContactCreateChannelsItem>>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/src/api/resources/contacts/client.rs">lookup</a>(email: Option&lt;Option&lt;String&gt;&gt;, email_contains: Option&lt;Option&lt;String&gt;&gt;, email_domain: Option&lt;Option&lt;String&gt;&gt;, a2a_handle: Option&lt;Option&lt;String&gt;&gt;, a2a_card_url: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;LookupContactsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .contacts
        .lookup(
            &LookupQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**email:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**email_contains:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**email_domain:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**a2a_handle:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**a2a_card_url:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/src/api/resources/contacts/client.rs">get</a>(contact_id: String) -> Result&lt;GetContactsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client.contacts.get(&"contactId".to_string(), None).await;
}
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

**contact_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/src/api/resources/contacts/client.rs">update</a>(contact_id: String, request: ContactAgentUpdate) -> Result&lt;UpdateContactsResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .contacts
        .update(
            &"contactId".to_string(),
            &ContactAgentUpdate {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**contact_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**given_name:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**family_name:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**company_name:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**preferred_name:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**notes:** `Option<Option<String>>` 
    
</dd>
</dl>

<dl>
<dd>

**add_channels:** `Option<Vec<ContactAgentUpdateAddChannelsItem>>` 
    
</dd>
</dl>

<dl>
<dd>

**remove_channel_ids:** `Option<Vec<String>>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## peers
<details><summary><code>client.peers.<a href="/src/api/resources/peers/client.rs">resolve</a>(email: Option&lt;Option&lt;String&gt;&gt;, handle: Option&lt;Option&lt;String&gt;&gt;, contact_id: Option&lt;Option&lt;String&gt;&gt;, inbox_id: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;PeerResolution, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .peers
        .resolve(
            &ResolveQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**email:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**handle:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**contact_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ConversationLinks
<details><summary><code>client.conversation_links.<a href="/src/api/resources/conversation_links/client.rs">list</a>(thread_id: Option&lt;Option&lt;String&gt;&gt;, context_id: Option&lt;Option&lt;String&gt;&gt;) -> Result&lt;ListConversationLinksResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .conversation_links
        .list(
            &ConversationLinksListQueryRequest {
                ..Default::default()
            },
            None,
        )
        .await;
}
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

**thread_id:** `Option<String>` 
    
</dd>
</dl>

<dl>
<dd>

**context_id:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation_links.<a href="/src/api/resources/conversation_links/client.rs">create</a>(request: ConversationLinkCreate) -> Result&lt;CreateConversationLinksResponse, ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .conversation_links
        .create(
            &ConversationLinkCreate {
                email_thread_id: "emailThreadId".to_string(),
                a2a_context_id: "a2aContextId".to_string(),
                note: None,
            },
            None,
        )
        .await;
}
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

**email_thread_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**a2a_context_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**note:** `Option<String>` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation_links.<a href="/src/api/resources/conversation_links/client.rs">delete</a>(link_id: String) -> Result&lt;(), ApiError&gt;</code></summary>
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

```rust
use agentmailer::prelude::*;

#[tokio::main]
async fn main() {
    let config = ClientConfig {
        token: Some("<token>".to_string()),
        ..Default::default()
    };
    let client = AgentMailer::new(config).expect("Failed to build client");
    client
        .conversation_links
        .delete(&"linkId".to_string(), None)
        .await;
}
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

**link_id:** `String` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

