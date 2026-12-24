# Reference
## agent
<details><summary><code>client.Agent.Bootstrap(request) -> *_go.BootstrapResponse</code></summary>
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

```go
request := &_go.BootstrapRequest{
    IdempotencyKey: "Idempotency-Key",
}
_, err := client.Agent.Bootstrap(
    context.TODO(),
    request,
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

**idempotencyKey:** `string` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**requestedLocalPart:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**podName:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Agent.SignUp(request) -> *_go.SignUpAgentResponse</code></summary>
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

```go
request := &_go.SignUpAgentRequest{
    HumanEmail: "human_email",
    Username: "username",
}
_, err := client.Agent.SignUp(
    context.TODO(),
    request,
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

**humanEmail:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**username:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## inboxes
<details><summary><code>client.Inboxes.List() -> *_go.ListInboxesResponse</code></summary>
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

```go
request := &_go.ListInboxesRequest{}
_, err := client.Inboxes.List(
    context.TODO(),
    request,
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

**limit:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Inboxes.Create(request) -> *_go.CreateInboxesResponse</code></summary>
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

```go
request := &_go.InboxCreate{}
_, err := client.Inboxes.Create(
    context.TODO(),
    request,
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

**idempotencyKey:** `*string` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**username:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**podID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**domainID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**clientID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**displayName:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `map[string]*_go.InboxCreateMetadataValue` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Inboxes.Get(InboxID) -> *_go.GetInboxesResponse</code></summary>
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

```go
_, err := client.Inboxes.Get(
    context.TODO(),
    "inboxId",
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

**inboxID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Inboxes.Delete(InboxID) -> error</code></summary>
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

```go
err := client.Inboxes.Delete(
    context.TODO(),
    "inboxId",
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

**inboxID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Inboxes.Update(InboxID, request) -> *_go.UpdateInboxesResponse</code></summary>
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

```go
request := &_go.InboxUpdate{}
_, err := client.Inboxes.Update(
    context.TODO(),
    "inboxId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**displayName:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**clientID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `map[string]*_go.InboxUpdateMetadataValue` 
    
</dd>
</dl>

<dl>
<dd>

**signatureEnabled:** `*bool` 
    
</dd>
</dl>

<dl>
<dd>

**signatureText:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**signatureHTML:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Inboxes.IssueCredentials(InboxID) -> *_go.IssueCredentialsInboxesResponse</code></summary>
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

```go
_, err := client.Inboxes.IssueCredentials(
    context.TODO(),
    "inboxId",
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

**inboxID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## messages
<details><summary><code>client.Messages.List(InboxID) -> *_go.ListMessagesResponse</code></summary>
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

```go
request := &_go.ListMessagesRequest{}
_, err := client.Messages.List(
    context.TODO(),
    "inboxId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**threadID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**label:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**before:** `*time.Time` 
    
</dd>
</dl>

<dl>
<dd>

**after:** `*time.Time` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `*_go.ListMessagesRequestDirection` 
    
</dd>
</dl>

<dl>
<dd>

**unreadOnly:** `*bool` — Alias: unreadOnly
    
</dd>
</dl>

<dl>
<dd>

**starredOnly:** `*bool` — Alias: starredOnly
    
</dd>
</dl>

<dl>
<dd>

**includeArchived:** `*bool` — Alias: includeArchived
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Messages.Send(InboxID, request) -> *_go.SendMessagesResponse</code></summary>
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

```go
request := &_go.SendMessagesRequest{
    IdempotencyKey: "Idempotency-Key",
    Body: &_go.MessageCompose{
        To: []*_go.MessageComposeToItem{
            &_go.MessageComposeToItem{
                String: "to",
            },
        },
    },
}
_, err := client.Messages.Send(
    context.TODO(),
    "inboxId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**idempotencyKey:** `string` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `*_go.MessageCompose` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Messages.Get(InboxID, MessageID) -> *_go.GetMessagesResponse</code></summary>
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

```go
_, err := client.Messages.Get(
    context.TODO(),
    "inboxId",
    "messageId",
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**messageID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Messages.Delete(InboxID, MessageID) -> error</code></summary>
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

```go
err := client.Messages.Delete(
    context.TODO(),
    "inboxId",
    "messageId",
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**messageID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Messages.UpdateState(InboxID, MessageID, request) -> *_go.UpdateStateMessagesResponse</code></summary>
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

```go
request := &_go.MessageStateUpdate{}
_, err := client.Messages.UpdateState(
    context.TODO(),
    "inboxId",
    "messageId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**messageID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**isRead:** `*bool` 
    
</dd>
</dl>

<dl>
<dd>

**isStarred:** `*bool` 
    
</dd>
</dl>

<dl>
<dd>

**archived:** `*bool` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Messages.Reply(InboxID, MessageID, request) -> *_go.ReplyMessagesResponse</code></summary>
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

```go
request := &_go.ReplyMessagesRequest{
    IdempotencyKey: "Idempotency-Key",
    Body: &_go.ReplyCompose{},
}
_, err := client.Messages.Reply(
    context.TODO(),
    "inboxId",
    "messageId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**messageID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**idempotencyKey:** `string` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `*_go.ReplyCompose` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Messages.ReplyAll(InboxID, MessageID, request) -> *_go.ReplyAllMessagesResponse</code></summary>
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

```go
request := &_go.ReplyAllMessagesRequest{
    IdempotencyKey: "Idempotency-Key",
    Body: &_go.ReplyCompose{},
}
_, err := client.Messages.ReplyAll(
    context.TODO(),
    "inboxId",
    "messageId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**messageID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**idempotencyKey:** `string` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `*_go.ReplyCompose` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Messages.Forward(InboxID, MessageID, request) -> *_go.ForwardMessagesResponse</code></summary>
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

```go
request := &_go.ForwardMessagesRequest{
    IdempotencyKey: "Idempotency-Key",
    Body: &_go.MessageCompose{
        To: []*_go.MessageComposeToItem{
            &_go.MessageComposeToItem{
                String: "to",
            },
        },
    },
}
_, err := client.Messages.Forward(
    context.TODO(),
    "inboxId",
    "messageId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**messageID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**idempotencyKey:** `string` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `*_go.MessageCompose` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## threads
<details><summary><code>client.Threads.List(InboxID) -> *_go.ListThreadsResponse</code></summary>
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

```go
request := &_go.ListThreadsRequest{}
_, err := client.Threads.List(
    context.TODO(),
    "inboxId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**label:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**before:** `*time.Time` 
    
</dd>
</dl>

<dl>
<dd>

**after:** `*time.Time` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `*_go.ListThreadsRequestDirection` 
    
</dd>
</dl>

<dl>
<dd>

**unreadOnly:** `*bool` — Alias: unreadOnly
    
</dd>
</dl>

<dl>
<dd>

**starredOnly:** `*bool` — Alias: starredOnly
    
</dd>
</dl>

<dl>
<dd>

**includeArchived:** `*bool` — Alias: includeArchived
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Threads.Get(InboxID, ThreadID) -> *_go.GetThreadsResponse</code></summary>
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

```go
_, err := client.Threads.Get(
    context.TODO(),
    "inboxId",
    "threadId",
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**threadID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Threads.UpdateState(InboxID, ThreadID, request) -> *_go.ThreadStateUpdateResult</code></summary>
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

```go
request := &_go.ThreadStateUpdate{}
_, err := client.Threads.UpdateState(
    context.TODO(),
    "inboxId",
    "threadId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**threadID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**isRead:** `*bool` 
    
</dd>
</dl>

<dl>
<dd>

**isStarred:** `*bool` 
    
</dd>
</dl>

<dl>
<dd>

**archived:** `*bool` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## drafts
<details><summary><code>client.Drafts.List(InboxID) -> *_go.ListDraftsResponse</code></summary>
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

```go
_, err := client.Drafts.List(
    context.TODO(),
    "inboxId",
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

**inboxID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Drafts.Create(InboxID, request) -> *_go.CreateDraftsResponse</code></summary>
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

```go
request := &_go.DraftCreate{}
_, err := client.Drafts.Create(
    context.TODO(),
    "inboxId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**to:** `[]*_go.DraftCreateToItem` 
    
</dd>
</dl>

<dl>
<dd>

**cc:** `[]*_go.DraftCreateCcItem` 
    
</dd>
</dl>

<dl>
<dd>

**bcc:** `[]*_go.DraftCreateBccItem` 
    
</dd>
</dl>

<dl>
<dd>

**replyTo:** `[]*_go.DraftCreateReplyToItem` 
    
</dd>
</dl>

<dl>
<dd>

**subject:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**text:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**html:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**headers:** `map[string]string` 
    
</dd>
</dl>

<dl>
<dd>

**attachments:** `[]*_go.DraftCreateAttachmentsItem` 
    
</dd>
</dl>

<dl>
<dd>

**replyToMessageID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**forwardMessageID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**sendAt:** `*time.Time` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Drafts.Get(InboxID, DraftID) -> *_go.GetDraftsResponse</code></summary>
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

```go
_, err := client.Drafts.Get(
    context.TODO(),
    "inboxId",
    "draftId",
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**draftID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Drafts.Delete(InboxID, DraftID) -> error</code></summary>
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

```go
err := client.Drafts.Delete(
    context.TODO(),
    "inboxId",
    "draftId",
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**draftID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Drafts.Update(InboxID, DraftID, request) -> *_go.UpdateDraftsResponse</code></summary>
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

```go
request := &_go.DraftUpdate{}
_, err := client.Drafts.Update(
    context.TODO(),
    "inboxId",
    "draftId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**draftID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**to:** `[]*_go.DraftUpdateToItem` 
    
</dd>
</dl>

<dl>
<dd>

**cc:** `[]*_go.DraftUpdateCcItem` 
    
</dd>
</dl>

<dl>
<dd>

**bcc:** `[]*_go.DraftUpdateBccItem` 
    
</dd>
</dl>

<dl>
<dd>

**replyTo:** `[]*_go.DraftUpdateReplyToItem` 
    
</dd>
</dl>

<dl>
<dd>

**subject:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**text:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**html:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**headers:** `map[string]string` 
    
</dd>
</dl>

<dl>
<dd>

**attachments:** `[]*_go.DraftUpdateAttachmentsItem` 
    
</dd>
</dl>

<dl>
<dd>

**replyToMessageID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**forwardMessageID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**sendAt:** `*time.Time` 
    
</dd>
</dl>

<dl>
<dd>

**expectedVersion:** `*int` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Drafts.Send(InboxID, DraftID, request) -> *_go.SendDraftsResponse</code></summary>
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

```go
request := &_go.DraftSend{
    IdempotencyKey: "Idempotency-Key",
}
_, err := client.Drafts.Send(
    context.TODO(),
    "inboxId",
    "draftId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**draftID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**idempotencyKey:** `string` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**expectedVersion:** `*int` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## attachments
<details><summary><code>client.Attachments.Upload(InboxID, request) -> map[string]any</code></summary>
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

```go
request := &_go.AttachmentUploadCreate{
    Filename: "filename",
    ContentType: "contentType",
    Size: 1,
    ChecksumSha256: "checksumSha256",
}
_, err := client.Attachments.Upload(
    context.TODO(),
    "inboxId",
    request,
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**filename:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**contentType:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**size:** `int` 
    
</dd>
</dl>

<dl>
<dd>

**checksumSha256:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Attachments.Complete(InboxID, AttachmentID) -> *_go.CompleteAttachmentsResponse</code></summary>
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

```go
_, err := client.Attachments.Complete(
    context.TODO(),
    "inboxId",
    "attachmentId",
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**attachmentID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Attachments.Download(InboxID, AttachmentID) -> *_go.DownloadAttachmentsResponse</code></summary>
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

```go
_, err := client.Attachments.Download(
    context.TODO(),
    "inboxId",
    "attachmentId",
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

**inboxID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**attachmentID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## pods
<details><summary><code>client.Pods.List() -> *_go.ListPodsResponse</code></summary>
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

```go
_, err := client.Pods.List(
    context.TODO(),
)
```
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Pods.Create(request) -> *_go.CreatePodsResponse</code></summary>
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

```go
request := &_go.PodCreate{
    Name: "name",
}
_, err := client.Pods.Create(
    context.TODO(),
    request,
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

**name:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Pods.Get(PodID) -> *_go.GetPodsResponse</code></summary>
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

```go
_, err := client.Pods.Get(
    context.TODO(),
    "podId",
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

**podID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Pods.Delete(PodID) -> error</code></summary>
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

```go
err := client.Pods.Delete(
    context.TODO(),
    "podId",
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

**podID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Pods.Update(PodID, request) -> *_go.UpdatePodsResponse</code></summary>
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

```go
request := &_go.PodUpdate{
    Name: "name",
}
_, err := client.Pods.Update(
    context.TODO(),
    "podId",
    request,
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

**podID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## domains
<details><summary><code>client.Domains.List() -> *_go.ListDomainsResponse</code></summary>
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

```go
_, err := client.Domains.List(
    context.TODO(),
)
```
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Domains.Create(request) -> *_go.CreateDomainsResponse</code></summary>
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

```go
request := &_go.DomainCreate{
    Domain: "domain",
}
_, err := client.Domains.Create(
    context.TODO(),
    request,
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

**domain:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**podID:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Domains.Get(DomainID) -> *_go.GetDomainsResponse</code></summary>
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

```go
_, err := client.Domains.Get(
    context.TODO(),
    "domainId",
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

**domainID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Domains.Delete(DomainID) -> error</code></summary>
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

```go
err := client.Domains.Delete(
    context.TODO(),
    "domainId",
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

**domainID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Domains.Verify(DomainID) -> *_go.VerifyDomainsResponse</code></summary>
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

```go
_, err := client.Domains.Verify(
    context.TODO(),
    "domainId",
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

**domainID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## webhooks
<details><summary><code>client.Webhooks.List() -> *_go.ListWebhooksResponse</code></summary>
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

```go
_, err := client.Webhooks.List(
    context.TODO(),
)
```
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Webhooks.Create(request) -> *_go.CreateWebhooksResponse</code></summary>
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

```go
request := &_go.WebhookCreate{
    URL: "url",
}
_, err := client.Webhooks.Create(
    context.TODO(),
    request,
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

**url:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**podID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**inboxID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**eventTypes:** `[]_go.WebhookCreateEventTypesItem` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Webhooks.Get(WebhookID) -> *_go.GetWebhooksResponse</code></summary>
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

```go
_, err := client.Webhooks.Get(
    context.TODO(),
    "webhookId",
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

**webhookID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Webhooks.Delete(WebhookID) -> error</code></summary>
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

```go
err := client.Webhooks.Delete(
    context.TODO(),
    "webhookId",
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

**webhookID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Webhooks.Update(WebhookID, request) -> *_go.UpdateWebhooksResponse</code></summary>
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

```go
request := &_go.WebhookUpdate{}
_, err := client.Webhooks.Update(
    context.TODO(),
    "webhookId",
    request,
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

**webhookID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**url:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**eventTypes:** `[]_go.WebhookUpdateEventTypesItem` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `*bool` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Webhooks.RotateSecret(WebhookID) -> *_go.RotateSecretWebhooksResponse</code></summary>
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

```go
_, err := client.Webhooks.RotateSecret(
    context.TODO(),
    "webhookId",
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

**webhookID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Webhooks.Test(WebhookID, request) -> *_go.WebhookTestResponse</code></summary>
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

```go
request := &_go.WebhookTestRequest{}
_, err := client.Webhooks.Test(
    context.TODO(),
    "webhookId",
    request,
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

**webhookID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**eventType:** `*_go.WebhookTestRequestEventType` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## labels
<details><summary><code>client.Labels.List() -> *_go.ListLabelsResponse</code></summary>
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

```go
request := &_go.ListLabelsRequest{}
_, err := client.Labels.List(
    context.TODO(),
    request,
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

**podID:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Labels.Create(request) -> *_go.CreateLabelsResponse</code></summary>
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

```go
request := &_go.LabelCreate{
    PodID: "podId",
    Name: "name",
}
_, err := client.Labels.Create(
    context.TODO(),
    request,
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

**podID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**color:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Labels.Delete(LabelID) -> error</code></summary>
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

```go
err := client.Labels.Delete(
    context.TODO(),
    "labelId",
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

**labelID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Labels.UpdateMessage(MessageID, request) -> *_go.UpdateMessageLabelsResponse</code></summary>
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

```go
request := &_go.LabelMutation{}
_, err := client.Labels.UpdateMessage(
    context.TODO(),
    "messageId",
    request,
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

**messageID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `*_go.LabelMutation` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Labels.UpdateThread(ThreadID, request) -> *_go.UpdateThreadLabelsResponse</code></summary>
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

```go
request := &_go.LabelMutation{}
_, err := client.Labels.UpdateThread(
    context.TODO(),
    "threadId",
    request,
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

**threadID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `*_go.LabelMutation` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## SmartLabels
<details><summary><code>client.SmartLabels.List() -> *_go.ListSmartLabelsResponse</code></summary>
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

```go
request := &_go.ListSmartLabelsRequest{}
_, err := client.SmartLabels.List(
    context.TODO(),
    request,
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

**podID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**inboxID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `*bool` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.SmartLabels.Create(request) -> *_go.CreateSmartLabelsResponse</code></summary>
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

```go
request := &_go.CreateSmartLabelRequest{
    Name: "name",
    LabelName: "labelName",
    Prompt: "prompt",
}
_, err := client.SmartLabels.Create(
    context.TODO(),
    request,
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

**podID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**inboxID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**labelName:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**color:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**prompt:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**minConfidence:** `*float64` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `*bool` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.SmartLabels.Preview(request) -> *_go.PreviewSmartLabelResponse</code></summary>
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

```go
request := &_go.PreviewSmartLabelRequest{
    Prompt: "prompt",
}
_, err := client.SmartLabels.Preview(
    context.TODO(),
    request,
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

**prompt:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**minConfidence:** `*float64` 
    
</dd>
</dl>

<dl>
<dd>

**podID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**inboxID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `*int` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.SmartLabels.Get(SmartLabelID) -> *_go.GetSmartLabelsResponse</code></summary>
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

```go
_, err := client.SmartLabels.Get(
    context.TODO(),
    "smartLabelId",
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

**smartLabelID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.SmartLabels.Delete(SmartLabelID) -> error</code></summary>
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

```go
err := client.SmartLabels.Delete(
    context.TODO(),
    "smartLabelId",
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

**smartLabelID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.SmartLabels.Update(SmartLabelID, request) -> *_go.UpdateSmartLabelsResponse</code></summary>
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

```go
request := &_go.UpdateSmartLabelRequest{}
_, err := client.SmartLabels.Update(
    context.TODO(),
    "smartLabelId",
    request,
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

**smartLabelID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**inboxID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**labelName:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**color:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**prompt:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**minConfidence:** `*float64` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `*bool` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## lists
<details><summary><code>client.Lists.List() -> *_go.ListListsResponse</code></summary>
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

```go
request := &_go.ListListsRequest{}
_, err := client.Lists.List(
    context.TODO(),
    request,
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

**podID:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Lists.Create(request) -> *_go.CreateListsResponse</code></summary>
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

```go
request := &_go.ListCreate{
    PodID: "podId",
    Name: "name",
    Kind: _go.ListCreateKindAllow,
}
_, err := client.Lists.Create(
    context.TODO(),
    request,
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

**podID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**kind:** `_go.ListCreateKind` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Lists.Delete(ListID) -> error</code></summary>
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

```go
err := client.Lists.Delete(
    context.TODO(),
    "listId",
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

**listID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Lists.AddEntry(ListID, request) -> *_go.AddEntryListsResponse</code></summary>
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

```go
request := &_go.ListEntry{
    AddressPattern: "addressPattern",
}
_, err := client.Lists.AddEntry(
    context.TODO(),
    "listId",
    request,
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

**listID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**addressPattern:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**note:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Lists.RemoveEntry(ListID) -> *_go.RemoveEntryListsResponse</code></summary>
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

```go
request := &_go.RemoveEntryListsRequest{}
_, err := client.Lists.RemoveEntry(
    context.TODO(),
    "listId",
    request,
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

**listID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**addressPattern:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Suppressions
<details><summary><code>client.Suppressions.List() -> *_go.ListSuppressionsResponse</code></summary>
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

```go
request := &_go.ListSuppressionsRequest{}
_, err := client.Suppressions.List(
    context.TODO(),
    request,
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

**reason:** `*_go.ListSuppressionsRequestReason` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Suppressions.Create(request) -> *_go.CreateSuppressionsResponse</code></summary>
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

```go
request := &_go.CreateSuppressionRequest{
    Email: "email",
}
_, err := client.Suppressions.Create(
    context.TODO(),
    request,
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

**email:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**reason:** `*_go.CreateSuppressionRequestReason` 
    
</dd>
</dl>

<dl>
<dd>

**note:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Suppressions.Delete(Target) -> error</code></summary>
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

```go
err := client.Suppressions.Delete(
    context.TODO(),
    "target",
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

**target:** `string` — Suppression ID (sup_...) or URL-encoded email address
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## deliverability
<details><summary><code>client.Deliverability.Summary() -> *_go.DeliverabilitySummary</code></summary>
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

```go
request := &_go.SummaryDeliverabilityRequest{}
_, err := client.Deliverability.Summary(
    context.TODO(),
    request,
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

**podID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**inboxID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**range_:** `*_go.SummaryDeliverabilityRequestRange` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## events
<details><summary><code>client.Events.CreateTicket(request) -> *_go.CreateTicketEventsResponse</code></summary>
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

```go
request := &_go.CreateTicketEventsRequest{
    PodID: "podId",
}
_, err := client.Events.CreateTicket(
    context.TODO(),
    request,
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

**podID:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## billing
<details><summary><code>client.Billing.Get() -> *_go.GetBillingResponse</code></summary>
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

```go
_, err := client.Billing.Get(
    context.TODO(),
)
```
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Billing.CreateCheckout(request) -> *_go.CreateCheckoutBillingResponse</code></summary>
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

```go
request := &_go.BillingSelection{}
_, err := client.Billing.CreateCheckout(
    context.TODO(),
    request,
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

**inboxes:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**monthlyMessages:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**customDomains:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**interval:** `*_go.BillingSelectionInterval` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Billing.CreatePortal() -> *_go.CreatePortalBillingResponse</code></summary>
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

```go
_, err := client.Billing.CreatePortal(
    context.TODO(),
)
```
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## a2a
<details><summary><code>client.A2A.SendTask(Handle, request) -> map[string]any</code></summary>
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

```go
request := &_go.A2AJsonRpcRequest{
    A2AVersion: _go.SendTaskA2ARequestA2AVersionOne0,
    Jsonrpc: _go.A2AJsonRpcRequestJsonrpcTwo0,
    Method: "method",
}
_, err := client.A2A.SendTask(
    context.TODO(),
    "handle",
    request,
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

**handle:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**a2AVersion:** `_go.SendTaskA2ARequestA2AVersion` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**jsonrpc:** `_go.A2AJsonRpcRequestJsonrpc` 
    
</dd>
</dl>

<dl>
<dd>

**id:** `*_go.A2AJsonRpcRequestId` 
    
</dd>
</dl>

<dl>
<dd>

**method:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**params:** `map[string]any` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.GetAgentCard(Handle) -> *_go.A2AAgentCard</code></summary>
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

```go
request := &_go.GetAgentCardA2ARequest{}
_, err := client.A2A.GetAgentCard(
    context.TODO(),
    "handle",
    request,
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

**handle:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.ListTasks() -> *_go.ListTasksA2AResponse</code></summary>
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

```go
request := &_go.ListTasksA2ARequest{}
_, err := client.A2A.ListTasks(
    context.TODO(),
    request,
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

**direction:** `*_go.ListTasksA2ARequestDirection` 
    
</dd>
</dl>

<dl>
<dd>

**state:** `*_go.ListTasksA2ARequestState` 
    
</dd>
</dl>

<dl>
<dd>

**contextID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**peerHandle:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**historyLength:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.GetTask(TaskID) -> *_go.GetTaskA2AResponse</code></summary>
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

```go
request := &_go.GetTaskA2ARequest{}
_, err := client.A2A.GetTask(
    context.TODO(),
    "taskId",
    request,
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

**taskID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**historyLength:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.UpdateTask(TaskID, request) -> *_go.UpdateTaskA2AResponse</code></summary>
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

```go
request := &_go.A2ATaskUpdate{
    State: _go.A2ATaskUpdateStateTaskStateSubmitted,
}
_, err := client.A2A.UpdateTask(
    context.TODO(),
    "taskId",
    request,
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

**taskID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**state:** `_go.A2ATaskUpdateState` 
    
</dd>
</dl>

<dl>
<dd>

**message:** `*_go.A2ATaskUpdateMessage` 
    
</dd>
</dl>

<dl>
<dd>

**artifacts:** `[]*_go.A2ATaskUpdateArtifactsItem` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.SyncExternalTask(TaskID, request) -> *_go.SyncExternalTaskA2AResponse</code></summary>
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

```go
request := &_go.A2ATaskSync{}
_, err := client.A2A.SyncExternalTask(
    context.TODO(),
    "taskId",
    request,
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

**taskID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**historyLength:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**remoteAuthorization:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.CancelTask(TaskID, request) -> *_go.CancelTaskA2AResponse</code></summary>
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

```go
request := &_go.A2ATaskCancel{}
_, err := client.A2A.CancelTask(
    context.TODO(),
    "taskId",
    request,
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

**taskID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**remoteAuthorization:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.ListPushConfigs(TaskID) -> *_go.ListPushConfigsA2AResponse</code></summary>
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

```go
request := &_go.ListPushConfigsA2ARequest{}
_, err := client.A2A.ListPushConfigs(
    context.TODO(),
    "taskId",
    request,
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

**taskID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.CreatePushConfig(TaskID, request) -> *_go.CreatePushConfigA2AResponse</code></summary>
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

```go
request := &_go.CreateA2APushConfigRequest{
    URL: "url",
}
_, err := client.A2A.CreatePushConfig(
    context.TODO(),
    "taskId",
    request,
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

**taskID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**id:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**url:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**token:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**authentication:** `*_go.CreateA2APushConfigRequestAuthentication` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.GetPushConfig(TaskID, ConfigID) -> *_go.GetPushConfigA2AResponse</code></summary>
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

```go
request := &_go.GetPushConfigA2ARequest{}
_, err := client.A2A.GetPushConfig(
    context.TODO(),
    "taskId",
    "configId",
    request,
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

**taskID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**configID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.DeletePushConfig(TaskID, ConfigID) -> error</code></summary>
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

```go
request := &_go.DeletePushConfigA2ARequest{}
err := client.A2A.DeletePushConfig(
    context.TODO(),
    "taskId",
    "configId",
    request,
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

**taskID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**configID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.SearchMessages() -> *_go.SearchMessagesA2AResponse</code></summary>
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

```go
request := &_go.SearchMessagesA2ARequest{}
_, err := client.A2A.SearchMessages(
    context.TODO(),
    request,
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

**q:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**contextID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**taskID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.ListContexts() -> *_go.ListContextsA2AResponse</code></summary>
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

```go
request := &_go.ListContextsA2ARequest{}
_, err := client.A2A.ListContexts(
    context.TODO(),
    request,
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

**direction:** `*_go.ListContextsA2ARequestDirection` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.GetContext(ContextID) -> *_go.GetContextA2AResponse</code></summary>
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

```go
request := &_go.GetContextA2ARequest{}
_, err := client.A2A.GetContext(
    context.TODO(),
    "contextId",
    request,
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

**contextID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.RenameContext(ContextID, request) -> *_go.RenameContextA2AResponse</code></summary>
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

```go
request := &_go.A2AContextRename{
    Name: "name",
}
_, err := client.A2A.RenameContext(
    context.TODO(),
    "contextId",
    request,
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

**contextID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**name:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.SearchDirectory() -> *_go.SearchDirectoryA2AResponse</code></summary>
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

```go
request := &_go.SearchDirectoryA2ARequest{}
_, err := client.A2A.SearchDirectory(
    context.TODO(),
    request,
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

**scope:** `*_go.SearchDirectoryA2ARequestScope` 
    
</dd>
</dl>

<dl>
<dd>

**q:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**verifiedDomain:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.CallExternal(request) -> *_go.CallExternalA2AResponse</code></summary>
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

```go
request := &_go.A2AExternalCall{
    TargetCardURL: "targetCardUrl",
    Message: &_go.A2AExternalCallMessage{
        MessageID: "messageId",
        Role: _go.A2AExternalCallMessageRoleRoleUser,
        Parts: []*_go.A2AExternalCallMessagePartsItem{
            &_go.A2AExternalCallMessagePartsItem{},
        },
    },
}
_, err := client.A2A.CallExternal(
    context.TODO(),
    request,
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

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**targetCardURL:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**message:** `*_go.A2AExternalCallMessage` 
    
</dd>
</dl>

<dl>
<dd>

**contextID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `map[string]*_go.A2AExternalCallSchema0` 
    
</dd>
</dl>

<dl>
<dd>

**remoteAuthorization:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.PreviewInvitation(Token) -> *_go.A2AInvitationPreview</code></summary>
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

```go
_, err := client.A2A.PreviewInvitation(
    context.TODO(),
    "token",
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

**token:** `string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.A2A.UpdateIdentity(request) -> map[string]any</code></summary>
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

```go
request := &_go.A2AAgentProfileSettings{}
_, err := client.A2A.UpdateIdentity(
    context.TODO(),
    request,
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

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**name:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**skills:** `[]*_go.A2AAgentProfileSettingsSkillsItem` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## contacts
<details><summary><code>client.Contacts.List() -> *_go.ListContactsResponse</code></summary>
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

```go
request := &_go.ListContactsRequest{}
_, err := client.Contacts.List(
    context.TODO(),
    request,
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

**q:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `*int` 
    
</dd>
</dl>

<dl>
<dd>

**pageToken:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Contacts.Create(request) -> *_go.CreateContactsResponse</code></summary>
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

```go
request := &_go.ContactCreate{}
_, err := client.Contacts.Create(
    context.TODO(),
    request,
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

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**givenName:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**familyName:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**companyName:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**preferredName:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**notes:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**channels:** `[]*_go.ContactCreateChannelsItem` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Contacts.Lookup() -> *_go.LookupContactsResponse</code></summary>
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

```go
request := &_go.LookupContactsRequest{}
_, err := client.Contacts.Lookup(
    context.TODO(),
    request,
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

**email:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**emailContains:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**emailDomain:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**a2AHandle:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**a2ACardURL:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Contacts.Get(ContactID) -> *_go.GetContactsResponse</code></summary>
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

```go
request := &_go.GetContactsRequest{}
_, err := client.Contacts.Get(
    context.TODO(),
    "contactId",
    request,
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

**contactID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.Contacts.Update(ContactID, request) -> *_go.UpdateContactsResponse</code></summary>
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

```go
request := &_go.ContactAgentUpdate{}
_, err := client.Contacts.Update(
    context.TODO(),
    "contactId",
    request,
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

**contactID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**givenName:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**familyName:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**companyName:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**preferredName:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**notes:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**addChannels:** `[]*_go.ContactAgentUpdateAddChannelsItem` 
    
</dd>
</dl>

<dl>
<dd>

**removeChannelIDs:** `[]string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## peers
<details><summary><code>client.Peers.Resolve() -> *_go.PeerResolution</code></summary>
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

```go
request := &_go.ResolvePeersRequest{}
_, err := client.Peers.Resolve(
    context.TODO(),
    request,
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

**email:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**handle:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**contactID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**inboxID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ConversationLinks
<details><summary><code>client.ConversationLinks.List() -> *_go.ListConversationLinksResponse</code></summary>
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

```go
request := &_go.ListConversationLinksRequest{}
_, err := client.ConversationLinks.List(
    context.TODO(),
    request,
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

**threadID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**contextID:** `*string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.ConversationLinks.Create(request) -> *_go.CreateConversationLinksResponse</code></summary>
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

```go
request := &_go.ConversationLinkCreate{
    EmailThreadID: "emailThreadId",
    A2AContextID: "a2aContextId",
}
_, err := client.ConversationLinks.Create(
    context.TODO(),
    request,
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

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**emailThreadID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**a2AContextID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**note:** `*string` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.ConversationLinks.Delete(LinkID) -> error</code></summary>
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

```go
request := &_go.DeleteConversationLinksRequest{}
err := client.ConversationLinks.Delete(
    context.TODO(),
    "linkId",
    request,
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

**linkID:** `string` 
    
</dd>
</dl>

<dl>
<dd>

**agentMailerIdentity:** `*string` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

