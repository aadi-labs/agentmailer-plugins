# Reference
## agent
<details><summary><code>client.agent.<a href="/lib/AgentMailer/agent/client.rb">bootstrap</a>(request) -> AgentMailer::Types::BootstrapResponse</code></summary>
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

```ruby
client.agent.bootstrap(idempotency_key: "Idempotency-Key")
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

**idempotency_key:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**requested_local_part:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**pod_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Agent::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agent.<a href="/lib/AgentMailer/agent/client.rb">sign_up</a>(request) -> AgentMailer::Agent::Types::SignUpAgentResponse</code></summary>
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

```ruby
client.agent.sign_up(
  human_email: "human_email",
  username: "username"
)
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

<dl>
<dd>

**request_options:** `AgentMailer::Agent::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## inboxes
<details><summary><code>client.inboxes.<a href="/lib/AgentMailer/inboxes/client.rb">list</a>() -> AgentMailer::Inboxes::Types::ListInboxesResponse</code></summary>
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

```ruby
client.inboxes.list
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

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Inboxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/lib/AgentMailer/inboxes/client.rb">create</a>(request) -> AgentMailer::Inboxes::Types::CreateInboxesResponse</code></summary>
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

```ruby
client.inboxes.create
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

**idempotency_key:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**username:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**pod_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**domain_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**client_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**display_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Internal::Types::Hash[String, AgentMailer::Inboxes::Types::InboxCreateMetadataValue]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Inboxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/lib/AgentMailer/inboxes/client.rb">get</a>(inbox_id:) -> AgentMailer::Inboxes::Types::GetInboxesResponse</code></summary>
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

```ruby
client.inboxes.get(inbox_id: "inboxId")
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

**request_options:** `AgentMailer::Inboxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/lib/AgentMailer/inboxes/client.rb">delete</a>(inbox_id:) -> </code></summary>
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

```ruby
client.inboxes.delete(inbox_id: "inboxId")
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

**request_options:** `AgentMailer::Inboxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/lib/AgentMailer/inboxes/client.rb">update</a>(inbox_id:, request) -> AgentMailer::Inboxes::Types::UpdateInboxesResponse</code></summary>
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

```ruby
client.inboxes.update(inbox_id: "inboxId")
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

**display_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**client_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Internal::Types::Hash[String, AgentMailer::Inboxes::Types::InboxUpdateMetadataValue]` 
    
</dd>
</dl>

<dl>
<dd>

**signature_enabled:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**signature_text:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**signature_html:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Inboxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="/lib/AgentMailer/inboxes/client.rb">issue_credentials</a>(inbox_id:) -> AgentMailer::Inboxes::Types::IssueCredentialsInboxesResponse</code></summary>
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

```ruby
client.inboxes.issue_credentials(inbox_id: "inboxId")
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

**request_options:** `AgentMailer::Inboxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## messages
<details><summary><code>client.messages.<a href="/lib/AgentMailer/messages/client.rb">list</a>(inbox_id:) -> AgentMailer::Messages::Types::ListMessagesResponse</code></summary>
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

```ruby
client.messages.list(inbox_id: "inboxId")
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

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**thread_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**label:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**before:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**after:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `AgentMailer::Messages::Types::ListMessagesRequestDirection` 
    
</dd>
</dl>

<dl>
<dd>

**unread_only:** `Internal::Types::Boolean` — Alias: unreadOnly
    
</dd>
</dl>

<dl>
<dd>

**starred_only:** `Internal::Types::Boolean` — Alias: starredOnly
    
</dd>
</dl>

<dl>
<dd>

**include_archived:** `Internal::Types::Boolean` — Alias: includeArchived
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Messages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/lib/AgentMailer/messages/client.rb">send_</a>(inbox_id:, request) -> AgentMailer::Messages::Types::SendMessagesResponse</code></summary>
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

```ruby
client.messages.send_(
  inbox_id: "inboxId",
  idempotency_key: "Idempotency-Key",
  to: ["to"]
)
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

**idempotency_key:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `AgentMailer::Types::MessageCompose` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Messages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/lib/AgentMailer/messages/client.rb">get</a>(inbox_id:, message_id:) -> AgentMailer::Messages::Types::GetMessagesResponse</code></summary>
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

```ruby
client.messages.get(
  inbox_id: "inboxId",
  message_id: "messageId"
)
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

**request_options:** `AgentMailer::Messages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/lib/AgentMailer/messages/client.rb">delete</a>(inbox_id:, message_id:) -> </code></summary>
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

```ruby
client.messages.delete(
  inbox_id: "inboxId",
  message_id: "messageId"
)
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

**request_options:** `AgentMailer::Messages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/lib/AgentMailer/messages/client.rb">update_state</a>(inbox_id:, message_id:, request) -> AgentMailer::Messages::Types::UpdateStateMessagesResponse</code></summary>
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

```ruby
client.messages.update_state(
  inbox_id: "inboxId",
  message_id: "messageId"
)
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

**is_read:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**is_starred:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**archived:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Messages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/lib/AgentMailer/messages/client.rb">reply</a>(inbox_id:, message_id:, request) -> AgentMailer::Messages::Types::ReplyMessagesResponse</code></summary>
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

```ruby
client.messages.reply(
  inbox_id: "inboxId",
  message_id: "messageId",
  idempotency_key: "Idempotency-Key"
)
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

**idempotency_key:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `AgentMailer::Types::ReplyCompose` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Messages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/lib/AgentMailer/messages/client.rb">reply_all</a>(inbox_id:, message_id:, request) -> AgentMailer::Messages::Types::ReplyAllMessagesResponse</code></summary>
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

```ruby
client.messages.reply_all(
  inbox_id: "inboxId",
  message_id: "messageId",
  idempotency_key: "Idempotency-Key"
)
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

**idempotency_key:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `AgentMailer::Types::ReplyCompose` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Messages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="/lib/AgentMailer/messages/client.rb">forward</a>(inbox_id:, message_id:, request) -> AgentMailer::Messages::Types::ForwardMessagesResponse</code></summary>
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

```ruby
client.messages.forward(
  inbox_id: "inboxId",
  message_id: "messageId",
  idempotency_key: "Idempotency-Key",
  to: ["to"]
)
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

**idempotency_key:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `AgentMailer::Types::MessageCompose` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Messages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## threads
<details><summary><code>client.threads.<a href="/lib/AgentMailer/threads/client.rb">list</a>(inbox_id:) -> AgentMailer::Threads::Types::ListThreadsResponse</code></summary>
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

```ruby
client.threads.list(inbox_id: "inboxId")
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

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**label:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**before:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**after:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `AgentMailer::Threads::Types::ListThreadsRequestDirection` 
    
</dd>
</dl>

<dl>
<dd>

**unread_only:** `Internal::Types::Boolean` — Alias: unreadOnly
    
</dd>
</dl>

<dl>
<dd>

**starred_only:** `Internal::Types::Boolean` — Alias: starredOnly
    
</dd>
</dl>

<dl>
<dd>

**include_archived:** `Internal::Types::Boolean` — Alias: includeArchived
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Threads::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/lib/AgentMailer/threads/client.rb">get</a>(inbox_id:, thread_id:) -> AgentMailer::Threads::Types::GetThreadsResponse</code></summary>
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

```ruby
client.threads.get(
  inbox_id: "inboxId",
  thread_id: "threadId"
)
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

**request_options:** `AgentMailer::Threads::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="/lib/AgentMailer/threads/client.rb">update_state</a>(inbox_id:, thread_id:, request) -> AgentMailer::Types::ThreadStateUpdateResult</code></summary>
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

```ruby
client.threads.update_state(
  inbox_id: "inboxId",
  thread_id: "threadId"
)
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

**is_read:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**is_starred:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**archived:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Threads::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## drafts
<details><summary><code>client.drafts.<a href="/lib/AgentMailer/drafts/client.rb">list</a>(inbox_id:) -> AgentMailer::Drafts::Types::ListDraftsResponse</code></summary>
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

```ruby
client.drafts.list(inbox_id: "inboxId")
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

**request_options:** `AgentMailer::Drafts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/lib/AgentMailer/drafts/client.rb">create</a>(inbox_id:, request) -> AgentMailer::Drafts::Types::CreateDraftsResponse</code></summary>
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

```ruby
client.drafts.create(inbox_id: "inboxId")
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

**to:** `Internal::Types::Array[AgentMailer::Drafts::Types::DraftCreateToItem]` 
    
</dd>
</dl>

<dl>
<dd>

**cc:** `Internal::Types::Array[AgentMailer::Drafts::Types::DraftCreateCcItem]` 
    
</dd>
</dl>

<dl>
<dd>

**bcc:** `Internal::Types::Array[AgentMailer::Drafts::Types::DraftCreateBccItem]` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to:** `Internal::Types::Array[AgentMailer::Drafts::Types::DraftCreateReplyToItem]` 
    
</dd>
</dl>

<dl>
<dd>

**subject:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**text:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**html:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**headers:** `Internal::Types::Hash[String, String]` 
    
</dd>
</dl>

<dl>
<dd>

**attachments:** `Internal::Types::Array[AgentMailer::Drafts::Types::DraftCreateAttachmentsItem]` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to_message_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**forward_message_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**send_at:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Drafts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/lib/AgentMailer/drafts/client.rb">get</a>(inbox_id:, draft_id:) -> AgentMailer::Drafts::Types::GetDraftsResponse</code></summary>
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

```ruby
client.drafts.get(
  inbox_id: "inboxId",
  draft_id: "draftId"
)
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

**request_options:** `AgentMailer::Drafts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/lib/AgentMailer/drafts/client.rb">delete</a>(inbox_id:, draft_id:) -> </code></summary>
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

```ruby
client.drafts.delete(
  inbox_id: "inboxId",
  draft_id: "draftId"
)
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

**request_options:** `AgentMailer::Drafts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/lib/AgentMailer/drafts/client.rb">update</a>(inbox_id:, draft_id:, request) -> AgentMailer::Drafts::Types::UpdateDraftsResponse</code></summary>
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

```ruby
client.drafts.update(
  inbox_id: "inboxId",
  draft_id: "draftId"
)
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

**to:** `Internal::Types::Array[AgentMailer::Drafts::Types::DraftUpdateToItem]` 
    
</dd>
</dl>

<dl>
<dd>

**cc:** `Internal::Types::Array[AgentMailer::Drafts::Types::DraftUpdateCcItem]` 
    
</dd>
</dl>

<dl>
<dd>

**bcc:** `Internal::Types::Array[AgentMailer::Drafts::Types::DraftUpdateBccItem]` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to:** `Internal::Types::Array[AgentMailer::Drafts::Types::DraftUpdateReplyToItem]` 
    
</dd>
</dl>

<dl>
<dd>

**subject:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**text:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**html:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**headers:** `Internal::Types::Hash[String, String]` 
    
</dd>
</dl>

<dl>
<dd>

**attachments:** `Internal::Types::Array[AgentMailer::Drafts::Types::DraftUpdateAttachmentsItem]` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to_message_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**forward_message_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**send_at:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**expected_version:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Drafts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="/lib/AgentMailer/drafts/client.rb">send_</a>(inbox_id:, draft_id:, request) -> AgentMailer::Drafts::Types::SendDraftsResponse</code></summary>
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

```ruby
client.drafts.send_(
  inbox_id: "inboxId",
  draft_id: "draftId",
  idempotency_key: "Idempotency-Key"
)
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

**idempotency_key:** `String` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**expected_version:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Drafts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## attachments
<details><summary><code>client.attachments.<a href="/lib/AgentMailer/attachments/client.rb">upload</a>(inbox_id:, request) -> Internal::Types::Hash[String, Object]</code></summary>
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

```ruby
client.attachments.upload(
  inbox_id: "inboxId",
  filename: "filename",
  content_type: "contentType",
  size: 1,
  checksum_sha256: "checksumSha256"
)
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

**size:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**checksum_sha256:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Attachments::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.attachments.<a href="/lib/AgentMailer/attachments/client.rb">complete</a>(inbox_id:, attachment_id:) -> AgentMailer::Attachments::Types::CompleteAttachmentsResponse</code></summary>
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

```ruby
client.attachments.complete(
  inbox_id: "inboxId",
  attachment_id: "attachmentId"
)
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

<dl>
<dd>

**request_options:** `AgentMailer::Attachments::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.attachments.<a href="/lib/AgentMailer/attachments/client.rb">download</a>(inbox_id:, attachment_id:) -> AgentMailer::Attachments::Types::DownloadAttachmentsResponse</code></summary>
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

```ruby
client.attachments.download(
  inbox_id: "inboxId",
  attachment_id: "attachmentId"
)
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

<dl>
<dd>

**request_options:** `AgentMailer::Attachments::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## pods
<details><summary><code>client.pods.<a href="/lib/AgentMailer/pods/client.rb">list</a>() -> AgentMailer::Pods::Types::ListPodsResponse</code></summary>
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

```ruby
client.pods.list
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

**request_options:** `AgentMailer::Pods::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/lib/AgentMailer/pods/client.rb">create</a>(request) -> AgentMailer::Pods::Types::CreatePodsResponse</code></summary>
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

```ruby
client.pods.create(name: "name")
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

<dl>
<dd>

**request_options:** `AgentMailer::Pods::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/lib/AgentMailer/pods/client.rb">get</a>(pod_id:) -> AgentMailer::Pods::Types::GetPodsResponse</code></summary>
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

```ruby
client.pods.get(pod_id: "podId")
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

**request_options:** `AgentMailer::Pods::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/lib/AgentMailer/pods/client.rb">delete</a>(pod_id:) -> </code></summary>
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

```ruby
client.pods.delete(pod_id: "podId")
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

**request_options:** `AgentMailer::Pods::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="/lib/AgentMailer/pods/client.rb">update</a>(pod_id:, request) -> AgentMailer::Pods::Types::UpdatePodsResponse</code></summary>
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

```ruby
client.pods.update(
  pod_id: "podId",
  name: "name"
)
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

**request_options:** `AgentMailer::Pods::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## domains
<details><summary><code>client.domains.<a href="/lib/AgentMailer/domains/client.rb">list</a>() -> AgentMailer::Domains::Types::ListDomainsResponse</code></summary>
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

```ruby
client.domains.list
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

**request_options:** `AgentMailer::Domains::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/lib/AgentMailer/domains/client.rb">create</a>(request) -> AgentMailer::Domains::Types::CreateDomainsResponse</code></summary>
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

```ruby
client.domains.create(domain: "domain")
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

**pod_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Domains::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/lib/AgentMailer/domains/client.rb">get</a>(domain_id:) -> AgentMailer::Domains::Types::GetDomainsResponse</code></summary>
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

```ruby
client.domains.get(domain_id: "domainId")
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

<dl>
<dd>

**request_options:** `AgentMailer::Domains::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/lib/AgentMailer/domains/client.rb">delete</a>(domain_id:) -> </code></summary>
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

```ruby
client.domains.delete(domain_id: "domainId")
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

<dl>
<dd>

**request_options:** `AgentMailer::Domains::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="/lib/AgentMailer/domains/client.rb">verify</a>(domain_id:) -> AgentMailer::Domains::Types::VerifyDomainsResponse</code></summary>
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

```ruby
client.domains.verify(domain_id: "domainId")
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

<dl>
<dd>

**request_options:** `AgentMailer::Domains::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## webhooks
<details><summary><code>client.webhooks.<a href="/lib/AgentMailer/webhooks/client.rb">list</a>() -> AgentMailer::Webhooks::Types::ListWebhooksResponse</code></summary>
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

```ruby
client.webhooks.list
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

**request_options:** `AgentMailer::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/AgentMailer/webhooks/client.rb">create</a>(request) -> AgentMailer::Webhooks::Types::CreateWebhooksResponse</code></summary>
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

```ruby
client.webhooks.create(url: "url")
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

**pod_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**event_types:** `Internal::Types::Array[AgentMailer::Webhooks::Types::WebhookCreateEventTypesItem]` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/AgentMailer/webhooks/client.rb">get</a>(webhook_id:) -> AgentMailer::Webhooks::Types::GetWebhooksResponse</code></summary>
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

```ruby
client.webhooks.get(webhook_id: "webhookId")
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

**request_options:** `AgentMailer::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/AgentMailer/webhooks/client.rb">delete</a>(webhook_id:) -> </code></summary>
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

```ruby
client.webhooks.delete(webhook_id: "webhookId")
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

**request_options:** `AgentMailer::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/AgentMailer/webhooks/client.rb">update</a>(webhook_id:, request) -> AgentMailer::Webhooks::Types::UpdateWebhooksResponse</code></summary>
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

```ruby
client.webhooks.update(webhook_id: "webhookId")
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

**url:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**event_types:** `Internal::Types::Array[AgentMailer::Webhooks::Types::WebhookUpdateEventTypesItem]` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/AgentMailer/webhooks/client.rb">rotate_secret</a>(webhook_id:) -> AgentMailer::Webhooks::Types::RotateSecretWebhooksResponse</code></summary>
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

```ruby
client.webhooks.rotate_secret(webhook_id: "webhookId")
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

**request_options:** `AgentMailer::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/AgentMailer/webhooks/client.rb">test</a>(webhook_id:, request) -> AgentMailer::Types::WebhookTestResponse</code></summary>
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

```ruby
client.webhooks.test(webhook_id: "webhookId")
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

**event_type:** `AgentMailer::Webhooks::Types::WebhookTestRequestEventType` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## labels
<details><summary><code>client.labels.<a href="/lib/AgentMailer/labels/client.rb">list</a>() -> AgentMailer::Labels::Types::ListLabelsResponse</code></summary>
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

```ruby
client.labels.list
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

**request_options:** `AgentMailer::Labels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/lib/AgentMailer/labels/client.rb">create</a>(request) -> AgentMailer::Labels::Types::CreateLabelsResponse</code></summary>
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

```ruby
client.labels.create(
  pod_id: "podId",
  name: "name"
)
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

**color:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Labels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/lib/AgentMailer/labels/client.rb">delete</a>(label_id:) -> </code></summary>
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

```ruby
client.labels.delete(label_id: "labelId")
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

<dl>
<dd>

**request_options:** `AgentMailer::Labels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/lib/AgentMailer/labels/client.rb">update_message</a>(message_id:, request) -> AgentMailer::Labels::Types::UpdateMessageLabelsResponse</code></summary>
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

```ruby
client.labels.update_message(message_id: "messageId")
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

<dl>
<dd>

**request:** `AgentMailer::Types::LabelMutation` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Labels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="/lib/AgentMailer/labels/client.rb">update_thread</a>(thread_id:, request) -> AgentMailer::Labels::Types::UpdateThreadLabelsResponse</code></summary>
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

```ruby
client.labels.update_thread(thread_id: "threadId")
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

<dl>
<dd>

**request:** `AgentMailer::Types::LabelMutation` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Labels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## SmartLabels
<details><summary><code>client.smart_labels.<a href="/lib/AgentMailer/smart_labels/client.rb">list</a>() -> AgentMailer::SmartLabels::Types::ListSmartLabelsResponse</code></summary>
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

```ruby
client.smart_labels.list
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::SmartLabels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="/lib/AgentMailer/smart_labels/client.rb">create</a>(request) -> AgentMailer::SmartLabels::Types::CreateSmartLabelsResponse</code></summary>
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

```ruby
client.smart_labels.create(
  name: "name",
  label_name: "labelName",
  prompt: "prompt"
)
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

**inbox_id:** `String` 
    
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

**color:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**prompt:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_confidence:** `Float` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::SmartLabels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="/lib/AgentMailer/smart_labels/client.rb">preview</a>(request) -> AgentMailer::Types::PreviewSmartLabelResponse</code></summary>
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

```ruby
client.smart_labels.preview(prompt: "prompt")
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

**min_confidence:** `Float` 
    
</dd>
</dl>

<dl>
<dd>

**pod_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::SmartLabels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="/lib/AgentMailer/smart_labels/client.rb">get</a>(smart_label_id:) -> AgentMailer::SmartLabels::Types::GetSmartLabelsResponse</code></summary>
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

```ruby
client.smart_labels.get(smart_label_id: "smartLabelId")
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

**request_options:** `AgentMailer::SmartLabels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="/lib/AgentMailer/smart_labels/client.rb">delete</a>(smart_label_id:) -> </code></summary>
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

```ruby
client.smart_labels.delete(smart_label_id: "smartLabelId")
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

**request_options:** `AgentMailer::SmartLabels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="/lib/AgentMailer/smart_labels/client.rb">update</a>(smart_label_id:, request) -> AgentMailer::SmartLabels::Types::UpdateSmartLabelsResponse</code></summary>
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

```ruby
client.smart_labels.update(smart_label_id: "smartLabelId")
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

**inbox_id:** `String` 
    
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

**color:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**prompt:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**min_confidence:** `Float` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::SmartLabels::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## lists
<details><summary><code>client.lists.<a href="/lib/AgentMailer/lists/client.rb">list</a>() -> AgentMailer::Lists::Types::ListListsResponse</code></summary>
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

```ruby
client.lists.list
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

**request_options:** `AgentMailer::Lists::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/lib/AgentMailer/lists/client.rb">create</a>(request) -> AgentMailer::Lists::Types::CreateListsResponse</code></summary>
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

```ruby
client.lists.create(
  pod_id: "podId",
  name: "name",
  kind: "allow"
)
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

**kind:** `AgentMailer::Lists::Types::ListCreateKind` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Lists::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/lib/AgentMailer/lists/client.rb">delete</a>(list_id:) -> </code></summary>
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

```ruby
client.lists.delete(list_id: "listId")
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

**request_options:** `AgentMailer::Lists::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/lib/AgentMailer/lists/client.rb">add_entry</a>(list_id:, request) -> AgentMailer::Lists::Types::AddEntryListsResponse</code></summary>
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

```ruby
client.lists.add_entry(
  list_id: "listId",
  address_pattern: "addressPattern"
)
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

**note:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Lists::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="/lib/AgentMailer/lists/client.rb">remove_entry</a>(list_id:) -> AgentMailer::Lists::Types::RemoveEntryListsResponse</code></summary>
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

```ruby
client.lists.remove_entry(list_id: "listId")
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

**request_options:** `AgentMailer::Lists::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Suppressions
<details><summary><code>client.suppressions.<a href="/lib/AgentMailer/suppressions/client.rb">list</a>() -> AgentMailer::Suppressions::Types::ListSuppressionsResponse</code></summary>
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

```ruby
client.suppressions.list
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

**reason:** `AgentMailer::Suppressions::Types::ListSuppressionsRequestReason` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Suppressions::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.suppressions.<a href="/lib/AgentMailer/suppressions/client.rb">create</a>(request) -> AgentMailer::Suppressions::Types::CreateSuppressionsResponse</code></summary>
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

```ruby
client.suppressions.create(email: "email")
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

**reason:** `AgentMailer::Suppressions::Types::CreateSuppressionRequestReason` 
    
</dd>
</dl>

<dl>
<dd>

**note:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Suppressions::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.suppressions.<a href="/lib/AgentMailer/suppressions/client.rb">delete</a>(target:) -> </code></summary>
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

```ruby
client.suppressions.delete(target: "target")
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

**request_options:** `AgentMailer::Suppressions::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## deliverability
<details><summary><code>client.deliverability.<a href="/lib/AgentMailer/deliverability/client.rb">summary</a>() -> AgentMailer::Types::DeliverabilitySummary</code></summary>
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

```ruby
client.deliverability.summary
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

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**range:** `AgentMailer::Deliverability::Types::SummaryDeliverabilityRequestRange` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Deliverability::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## events
<details><summary><code>client.events.<a href="/lib/AgentMailer/events/client.rb">create_ticket</a>(request) -> AgentMailer::Events::Types::CreateTicketEventsResponse</code></summary>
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

```ruby
client.events.create_ticket(pod_id: "podId")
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

**request_options:** `AgentMailer::Events::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## billing
<details><summary><code>client.billing.<a href="/lib/AgentMailer/billing/client.rb">get</a>() -> AgentMailer::Billing::Types::GetBillingResponse</code></summary>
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

```ruby
client.billing.get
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

**request_options:** `AgentMailer::Billing::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.billing.<a href="/lib/AgentMailer/billing/client.rb">create_checkout</a>(request) -> AgentMailer::Billing::Types::CreateCheckoutBillingResponse</code></summary>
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

```ruby
client.billing.create_checkout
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

**inboxes:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**monthly_messages:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**custom_domains:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**interval:** `AgentMailer::Billing::Types::BillingSelectionInterval` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Billing::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.billing.<a href="/lib/AgentMailer/billing/client.rb">create_portal</a>() -> AgentMailer::Billing::Types::CreatePortalBillingResponse</code></summary>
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

```ruby
client.billing.create_portal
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

**request_options:** `AgentMailer::Billing::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## a2a
<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">send_task</a>(handle:, request) -> Internal::Types::Hash[String, Object]</code></summary>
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

```ruby
client.a2a.send_task(
  handle: "handle",
  a2a_version: "1.0",
  jsonrpc: "2.0",
  id: nil,
  method_: "method"
)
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

**a2a_version:** `AgentMailer::A2A::Types::SendTaskA2ARequestA2AVersion` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**jsonrpc:** `AgentMailer::A2A::Types::A2AJsonRpcRequestJsonrpc` 
    
</dd>
</dl>

<dl>
<dd>

**id:** `AgentMailer::A2A::Types::A2AJsonRpcRequestId` 
    
</dd>
</dl>

<dl>
<dd>

**method_:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**params:** `Internal::Types::Hash[String, Object]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">get_agent_card</a>(handle:) -> AgentMailer::Types::A2AAgentCard</code></summary>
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

```ruby
client.a2a.get_agent_card(handle: "handle")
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">list_tasks</a>() -> AgentMailer::A2A::Types::ListTasksA2AResponse</code></summary>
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

```ruby
client.a2a.list_tasks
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

**direction:** `AgentMailer::A2A::Types::ListTasksA2ARequestDirection` 
    
</dd>
</dl>

<dl>
<dd>

**state:** `AgentMailer::A2A::Types::ListTasksA2ARequestState` 
    
</dd>
</dl>

<dl>
<dd>

**context_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**peer_handle:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**history_length:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">get_task</a>(task_id:) -> AgentMailer::A2A::Types::GetTaskA2AResponse</code></summary>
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

```ruby
client.a2a.get_task(task_id: "taskId")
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

**history_length:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">update_task</a>(task_id:, request) -> AgentMailer::A2A::Types::UpdateTaskA2AResponse</code></summary>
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

```ruby
client.a2a.update_task(
  task_id: "taskId",
  state: "TASK_STATE_SUBMITTED"
)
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**state:** `AgentMailer::A2A::Types::A2ATaskUpdateState` 
    
</dd>
</dl>

<dl>
<dd>

**message:** `AgentMailer::A2A::Types::A2ATaskUpdateMessage` 
    
</dd>
</dl>

<dl>
<dd>

**artifacts:** `Internal::Types::Array[AgentMailer::A2A::Types::A2ATaskUpdateArtifactsItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">sync_external_task</a>(task_id:, request) -> AgentMailer::A2A::Types::SyncExternalTaskA2AResponse</code></summary>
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

```ruby
client.a2a.sync_external_task(task_id: "taskId")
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

**history_length:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**remote_authorization:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">cancel_task</a>(task_id:, request) -> AgentMailer::A2A::Types::CancelTaskA2AResponse</code></summary>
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

```ruby
client.a2a.cancel_task(task_id: "taskId")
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**remote_authorization:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">list_push_configs</a>(task_id:) -> AgentMailer::A2A::Types::ListPushConfigsA2AResponse</code></summary>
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

```ruby
client.a2a.list_push_configs(task_id: "taskId")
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">create_push_config</a>(task_id:, request) -> AgentMailer::A2A::Types::CreatePushConfigA2AResponse</code></summary>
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

```ruby
client.a2a.create_push_config(
  task_id: "taskId",
  url: "url"
)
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**url:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**authentication:** `AgentMailer::A2A::Types::CreateA2APushConfigRequestAuthentication` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">get_push_config</a>(task_id:, config_id:) -> AgentMailer::A2A::Types::GetPushConfigA2AResponse</code></summary>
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

```ruby
client.a2a.get_push_config(
  task_id: "taskId",
  config_id: "configId"
)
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

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">delete_push_config</a>(task_id:, config_id:) -> </code></summary>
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

```ruby
client.a2a.delete_push_config(
  task_id: "taskId",
  config_id: "configId"
)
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

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">search_messages</a>() -> AgentMailer::A2A::Types::SearchMessagesA2AResponse</code></summary>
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

```ruby
client.a2a.search_messages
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

**q:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**context_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**task_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">list_contexts</a>() -> AgentMailer::A2A::Types::ListContextsA2AResponse</code></summary>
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

```ruby
client.a2a.list_contexts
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

**direction:** `AgentMailer::A2A::Types::ListContextsA2ARequestDirection` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">get_context</a>(context_id:) -> AgentMailer::A2A::Types::GetContextA2AResponse</code></summary>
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

```ruby
client.a2a.get_context(context_id: "contextId")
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">rename_context</a>(context_id:, request) -> AgentMailer::A2A::Types::RenameContextA2AResponse</code></summary>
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

```ruby
client.a2a.rename_context(
  context_id: "contextId",
  name: "name"
)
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">search_directory</a>() -> AgentMailer::A2A::Types::SearchDirectoryA2AResponse</code></summary>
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

```ruby
client.a2a.search_directory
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

**scope:** `AgentMailer::A2A::Types::SearchDirectoryA2ARequestScope` 
    
</dd>
</dl>

<dl>
<dd>

**q:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**verified_domain:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">call_external</a>(request) -> AgentMailer::A2A::Types::CallExternalA2AResponse</code></summary>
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

```ruby
client.a2a.call_external(
  target_card_url: "targetCardUrl",
  message: {
    messageId: "messageId",
    role: "ROLE_USER",
    parts: [{}]
  }
)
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**target_card_url:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**message:** `AgentMailer::A2A::Types::A2AExternalCallMessage` 
    
</dd>
</dl>

<dl>
<dd>

**context_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `Internal::Types::Hash[String, AgentMailer::Types::A2AExternalCallSchema0]` 
    
</dd>
</dl>

<dl>
<dd>

**remote_authorization:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">preview_invitation</a>(token:) -> AgentMailer::Types::A2AInvitationPreview</code></summary>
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

```ruby
client.a2a.preview_invitation(token: "token")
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

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="/lib/AgentMailer/a2a/client.rb">update_identity</a>(request) -> Internal::Types::Hash[String, Object]</code></summary>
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

```ruby
client.a2a.update_identity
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**skills:** `Internal::Types::Array[AgentMailer::A2A::Types::A2AAgentProfileSettingsSkillsItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::A2A::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## contacts
<details><summary><code>client.contacts.<a href="/lib/AgentMailer/contacts/client.rb">list</a>() -> AgentMailer::Contacts::Types::ListContactsResponse</code></summary>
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

```ruby
client.contacts.list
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

**q:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/AgentMailer/contacts/client.rb">create</a>(request) -> AgentMailer::Contacts::Types::CreateContactsResponse</code></summary>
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

```ruby
client.contacts.create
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**given_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**family_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**company_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**preferred_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**notes:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**channels:** `Internal::Types::Array[AgentMailer::Contacts::Types::ContactCreateChannelsItem]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/AgentMailer/contacts/client.rb">lookup</a>() -> AgentMailer::Contacts::Types::LookupContactsResponse</code></summary>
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

```ruby
client.contacts.lookup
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

**email_contains:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**email_domain:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**a2a_handle:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**a2a_card_url:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/AgentMailer/contacts/client.rb">get</a>(contact_id:) -> AgentMailer::Contacts::Types::GetContactsResponse</code></summary>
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

```ruby
client.contacts.get(contact_id: "contactId")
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/AgentMailer/contacts/client.rb">update</a>(contact_id:, request) -> AgentMailer::Contacts::Types::UpdateContactsResponse</code></summary>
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

```ruby
client.contacts.update(contact_id: "contactId")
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**given_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**family_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**company_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**preferred_name:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**notes:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**add_channels:** `Internal::Types::Array[AgentMailer::Contacts::Types::ContactAgentUpdateAddChannelsItem]` 
    
</dd>
</dl>

<dl>
<dd>

**remove_channel_ids:** `Internal::Types::Array[String]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## peers
<details><summary><code>client.peers.<a href="/lib/AgentMailer/peers/client.rb">resolve</a>() -> AgentMailer::Types::PeerResolution</code></summary>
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

```ruby
client.peers.resolve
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

**handle:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**contact_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::Peers::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ConversationLinks
<details><summary><code>client.conversation_links.<a href="/lib/AgentMailer/conversation_links/client.rb">list</a>() -> AgentMailer::ConversationLinks::Types::ListConversationLinksResponse</code></summary>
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

```ruby
client.conversation_links.list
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

<dl>
<dd>

**context_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::ConversationLinks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation_links.<a href="/lib/AgentMailer/conversation_links/client.rb">create</a>(request) -> AgentMailer::ConversationLinks::Types::CreateConversationLinksResponse</code></summary>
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

```ruby
client.conversation_links.create(
  email_thread_id: "emailThreadId",
  a2a_context_id: "a2aContextId"
)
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

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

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

**note:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::ConversationLinks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation_links.<a href="/lib/AgentMailer/conversation_links/client.rb">delete</a>(link_id:) -> </code></summary>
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

```ruby
client.conversation_links.delete(link_id: "linkId")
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

<dl>
<dd>

**agent_mailer_identity:** `String` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `AgentMailer::ConversationLinks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

