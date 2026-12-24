# Reference
## agent
<details><summary><code>client.agent.<a href="src/agentmailer/agent/client.py#L30-L75">bootstrap</a>(...) -> BootstrapResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.agent.bootstrap(
    idempotency_key="Idempotency-Key",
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

**idempotency_key:** `str` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**requested_local_part:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**pod_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agent.<a href="src/agentmailer/agent/client.py#L77-L112">sign_up</a>(...) -> SignUpAgentResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.agent.sign_up(
    human_email="human_email",
    username="username",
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

**human_email:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**username:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## inboxes
<details><summary><code>client.inboxes.<a href="src/agentmailer/inboxes/client.py#L35-L69">list</a>(...) -> ListInboxesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.inboxes.list()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="src/agentmailer/inboxes/client.py#L71-L130">create</a>(...) -> CreateInboxesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.inboxes.create()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**idempotency_key:** `typing.Optional[str]` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**username:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**pod_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**domain_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**client_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**display_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `typing.Optional[typing.Dict[str, InboxCreateMetadataValue]]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="src/agentmailer/inboxes/client.py#L132-L160">get</a>(...) -> GetInboxesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.inboxes.get(
    inbox_id="inboxId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="src/agentmailer/inboxes/client.py#L162-L189">delete</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.inboxes.delete(
    inbox_id="inboxId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="src/agentmailer/inboxes/client.py#L191-L251">update</a>(...) -> UpdateInboxesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.inboxes.update(
    inbox_id="inboxId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**display_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**client_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `typing.Optional[typing.Dict[str, typing.Optional[InboxUpdateMetadataValue]]]` 
    
</dd>
</dl>

<dl>
<dd>

**signature_enabled:** `typing.Optional[bool]` 
    
</dd>
</dl>

<dl>
<dd>

**signature_text:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**signature_html:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.inboxes.<a href="src/agentmailer/inboxes/client.py#L253-L283">issue_credentials</a>(...) -> IssueCredentialsInboxesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.inboxes.issue_credentials(
    inbox_id="inboxId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## messages
<details><summary><code>client.messages.<a href="src/agentmailer/messages/client.py#L47-L130">list</a>(...) -> ListMessagesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.messages.list(
    inbox_id="inboxId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**thread_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**label:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**before:** `typing.Optional[datetime.datetime]` 
    
</dd>
</dl>

<dl>
<dd>

**after:** `typing.Optional[datetime.datetime]` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `typing.Optional[ListMessagesRequestDirection]` 
    
</dd>
</dl>

<dl>
<dd>

**unread_only:** `typing.Optional[bool]` — Alias: unreadOnly
    
</dd>
</dl>

<dl>
<dd>

**starred_only:** `typing.Optional[bool]` — Alias: starredOnly
    
</dd>
</dl>

<dl>
<dd>

**include_archived:** `typing.Optional[bool]` — Alias: includeArchived
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="src/agentmailer/messages/client.py#L132-L215">send</a>(...) -> SendMessagesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.messages.send(
    inbox_id="inboxId",
    idempotency_key="Idempotency-Key",
    to=[
        "to"
    ],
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**idempotency_key:** `str` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `MessageCompose` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="src/agentmailer/messages/client.py#L217-L250">get</a>(...) -> GetMessagesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.messages.get(
    inbox_id="inboxId",
    message_id="messageId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="src/agentmailer/messages/client.py#L252-L284">delete</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.messages.delete(
    inbox_id="inboxId",
    message_id="messageId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="src/agentmailer/messages/client.py#L286-L339">update_state</a>(...) -> UpdateStateMessagesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.messages.update_state(
    inbox_id="inboxId",
    message_id="messageId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**is_read:** `typing.Optional[bool]` 
    
</dd>
</dl>

<dl>
<dd>

**is_starred:** `typing.Optional[bool]` 
    
</dd>
</dl>

<dl>
<dd>

**archived:** `typing.Optional[bool]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="src/agentmailer/messages/client.py#L341-L428">reply</a>(...) -> ReplyMessagesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.messages.reply(
    inbox_id="inboxId",
    message_id="messageId",
    idempotency_key="Idempotency-Key",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**idempotency_key:** `str` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `ReplyCompose` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="src/agentmailer/messages/client.py#L430-L517">reply_all</a>(...) -> ReplyAllMessagesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.messages.reply_all(
    inbox_id="inboxId",
    message_id="messageId",
    idempotency_key="Idempotency-Key",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**idempotency_key:** `str` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `ReplyCompose` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.messages.<a href="src/agentmailer/messages/client.py#L519-L607">forward</a>(...) -> ForwardMessagesResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.messages.forward(
    inbox_id="inboxId",
    message_id="messageId",
    idempotency_key="Idempotency-Key",
    to=[
        "to"
    ],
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**message_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**idempotency_key:** `str` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**request:** `MessageCompose` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## threads
<details><summary><code>client.threads.<a href="src/agentmailer/threads/client.py#L33-L112">list</a>(...) -> ListThreadsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.threads.list(
    inbox_id="inboxId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**label:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**before:** `typing.Optional[datetime.datetime]` 
    
</dd>
</dl>

<dl>
<dd>

**after:** `typing.Optional[datetime.datetime]` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `typing.Optional[ListThreadsRequestDirection]` 
    
</dd>
</dl>

<dl>
<dd>

**unread_only:** `typing.Optional[bool]` — Alias: unreadOnly
    
</dd>
</dl>

<dl>
<dd>

**starred_only:** `typing.Optional[bool]` — Alias: starredOnly
    
</dd>
</dl>

<dl>
<dd>

**include_archived:** `typing.Optional[bool]` — Alias: includeArchived
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="src/agentmailer/threads/client.py#L114-L147">get</a>(...) -> GetThreadsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.threads.get(
    inbox_id="inboxId",
    thread_id="threadId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**thread_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.threads.<a href="src/agentmailer/threads/client.py#L149-L202">update_state</a>(...) -> ThreadStateUpdateResult</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.threads.update_state(
    inbox_id="inboxId",
    thread_id="threadId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**thread_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**is_read:** `typing.Optional[bool]` 
    
</dd>
</dl>

<dl>
<dd>

**is_starred:** `typing.Optional[bool]` 
    
</dd>
</dl>

<dl>
<dd>

**archived:** `typing.Optional[bool]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## drafts
<details><summary><code>client.drafts.<a href="src/agentmailer/drafts/client.py#L44-L72">list</a>(...) -> ListDraftsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.drafts.list(
    inbox_id="inboxId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="src/agentmailer/drafts/client.py#L74-L158">create</a>(...) -> CreateDraftsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.drafts.create(
    inbox_id="inboxId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**to:** `typing.Optional[typing.List[DraftCreateToItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**cc:** `typing.Optional[typing.List[DraftCreateCcItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**bcc:** `typing.Optional[typing.List[DraftCreateBccItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to:** `typing.Optional[typing.List[DraftCreateReplyToItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**subject:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**text:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**html:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**headers:** `typing.Optional[typing.Dict[str, str]]` 
    
</dd>
</dl>

<dl>
<dd>

**attachments:** `typing.Optional[typing.List[DraftCreateAttachmentsItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to_message_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**forward_message_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**send_at:** `typing.Optional[datetime.datetime]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="src/agentmailer/drafts/client.py#L160-L193">get</a>(...) -> GetDraftsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.drafts.get(
    inbox_id="inboxId",
    draft_id="draftId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**draft_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="src/agentmailer/drafts/client.py#L195-L225">delete</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.drafts.delete(
    inbox_id="inboxId",
    draft_id="draftId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**draft_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="src/agentmailer/drafts/client.py#L227-L320">update</a>(...) -> UpdateDraftsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.drafts.update(
    inbox_id="inboxId",
    draft_id="draftId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**draft_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**to:** `typing.Optional[typing.List[DraftUpdateToItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**cc:** `typing.Optional[typing.List[DraftUpdateCcItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**bcc:** `typing.Optional[typing.List[DraftUpdateBccItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to:** `typing.Optional[typing.List[DraftUpdateReplyToItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**subject:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**text:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**html:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**headers:** `typing.Optional[typing.Dict[str, str]]` 
    
</dd>
</dl>

<dl>
<dd>

**attachments:** `typing.Optional[typing.List[DraftUpdateAttachmentsItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**reply_to_message_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**forward_message_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**send_at:** `typing.Optional[datetime.datetime]` 
    
</dd>
</dl>

<dl>
<dd>

**expected_version:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.drafts.<a href="src/agentmailer/drafts/client.py#L322-L373">send</a>(...) -> SendDraftsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.drafts.send(
    inbox_id="inboxId",
    draft_id="draftId",
    idempotency_key="Idempotency-Key",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**draft_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**idempotency_key:** `str` — Stable caller-generated key used to make retries safe without duplicating the operation.
    
</dd>
</dl>

<dl>
<dd>

**expected_version:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## attachments
<details><summary><code>client.attachments.<a href="src/agentmailer/attachments/client.py#L30-L86">upload</a>(...) -> typing.Dict[str, typing.Any]</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.attachments.upload(
    inbox_id="inboxId",
    filename="filename",
    content_type="contentType",
    size=1,
    checksum_sha256="checksumSha256",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**filename:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**content_type:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**size:** `int` 
    
</dd>
</dl>

<dl>
<dd>

**checksum_sha256:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.attachments.<a href="src/agentmailer/attachments/client.py#L88-L121">complete</a>(...) -> CompleteAttachmentsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.attachments.complete(
    inbox_id="inboxId",
    attachment_id="attachmentId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**attachment_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.attachments.<a href="src/agentmailer/attachments/client.py#L123-L156">download</a>(...) -> DownloadAttachmentsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.attachments.download(
    inbox_id="inboxId",
    attachment_id="attachmentId",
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

**inbox_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**attachment_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## pods
<details><summary><code>client.pods.<a href="src/agentmailer/pods/client.py#L32-L56">list</a>() -> ListPodsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.pods.list()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="src/agentmailer/pods/client.py#L58-L86">create</a>(...) -> CreatePodsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.pods.create(
    name="name",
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

**name:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="src/agentmailer/pods/client.py#L88-L116">get</a>(...) -> GetPodsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.pods.get(
    pod_id="podId",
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

**pod_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="src/agentmailer/pods/client.py#L118-L145">delete</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.pods.delete(
    pod_id="podId",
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

**pod_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pods.<a href="src/agentmailer/pods/client.py#L147-L180">update</a>(...) -> UpdatePodsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.pods.update(
    pod_id="podId",
    name="name",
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

**pod_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## domains
<details><summary><code>client.domains.<a href="src/agentmailer/domains/client.py#L32-L56">list</a>() -> ListDomainsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.domains.list()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="src/agentmailer/domains/client.py#L58-L94">create</a>(...) -> CreateDomainsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.domains.create(
    domain="domain",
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

**domain:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**pod_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="src/agentmailer/domains/client.py#L96-L124">get</a>(...) -> GetDomainsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.domains.get(
    domain_id="domainId",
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

**domain_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="src/agentmailer/domains/client.py#L126-L153">delete</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.domains.delete(
    domain_id="domainId",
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

**domain_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.domains.<a href="src/agentmailer/domains/client.py#L155-L185">verify</a>(...) -> VerifyDomainsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.domains.verify(
    domain_id="domainId",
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

**domain_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## webhooks
<details><summary><code>client.webhooks.<a href="src/agentmailer/webhooks/client.py#L37-L61">list</a>() -> ListWebhooksResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.webhooks.list()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="src/agentmailer/webhooks/client.py#L63-L115">create</a>(...) -> CreateWebhooksResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.webhooks.create(
    url="url",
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

**url:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**pod_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**event_types:** `typing.Optional[typing.List[WebhookCreateEventTypesItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="src/agentmailer/webhooks/client.py#L117-L145">get</a>(...) -> GetWebhooksResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.webhooks.get(
    webhook_id="webhookId",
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

**webhook_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="src/agentmailer/webhooks/client.py#L147-L174">delete</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.webhooks.delete(
    webhook_id="webhookId",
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

**webhook_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="src/agentmailer/webhooks/client.py#L176-L228">update</a>(...) -> UpdateWebhooksResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.webhooks.update(
    webhook_id="webhookId",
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

**webhook_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**url:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**event_types:** `typing.Optional[typing.List[WebhookUpdateEventTypesItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `typing.Optional[bool]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="src/agentmailer/webhooks/client.py#L230-L260">rotate_secret</a>(...) -> RotateSecretWebhooksResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.webhooks.rotate_secret(
    webhook_id="webhookId",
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

**webhook_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="src/agentmailer/webhooks/client.py#L262-L298">test</a>(...) -> WebhookTestResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.webhooks.test(
    webhook_id="webhookId",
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

**webhook_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**event_type:** `typing.Optional[WebhookTestRequestEventType]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## labels
<details><summary><code>client.labels.<a href="src/agentmailer/labels/client.py#L32-L60">list</a>(...) -> ListLabelsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.labels.list()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pod_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="src/agentmailer/labels/client.py#L62-L102">create</a>(...) -> CreateLabelsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.labels.create(
    pod_id="podId",
    name="name",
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

**pod_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**color:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="src/agentmailer/labels/client.py#L104-L131">delete</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.labels.delete(
    label_id="labelId",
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

**label_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="src/agentmailer/labels/client.py#L133-L172">update_message</a>(...) -> UpdateMessageLabelsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.labels.update_message(
    message_id="messageId",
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

**message_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `LabelMutation` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.labels.<a href="src/agentmailer/labels/client.py#L174-L213">update_thread</a>(...) -> UpdateThreadLabelsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.labels.update_thread(
    thread_id="threadId",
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

**thread_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `LabelMutation` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## SmartLabels
<details><summary><code>client.smart_labels.<a href="src/agentmailer/smart_labels/client.py#L33-L72">list</a>(...) -> ListSmartLabelsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.smart_labels.list()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pod_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `typing.Optional[bool]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="src/agentmailer/smart_labels/client.py#L74-L140">create</a>(...) -> CreateSmartLabelsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.smart_labels.create(
    name="name",
    label_name="labelName",
    prompt="prompt",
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

**name:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**label_name:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**prompt:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**pod_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**color:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**min_confidence:** `typing.Optional[float]` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `typing.Optional[bool]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="src/agentmailer/smart_labels/client.py#L142-L194">preview</a>(...) -> PreviewSmartLabelResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.smart_labels.preview(
    prompt="prompt",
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

**prompt:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**min_confidence:** `typing.Optional[float]` 
    
</dd>
</dl>

<dl>
<dd>

**pod_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="src/agentmailer/smart_labels/client.py#L196-L226">get</a>(...) -> GetSmartLabelsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.smart_labels.get(
    smart_label_id="smartLabelId",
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

**smart_label_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="src/agentmailer/smart_labels/client.py#L228-L255">delete</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.smart_labels.delete(
    smart_label_id="smartLabelId",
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

**smart_label_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.smart_labels.<a href="src/agentmailer/smart_labels/client.py#L257-L321">update</a>(...) -> UpdateSmartLabelsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.smart_labels.update(
    smart_label_id="smartLabelId",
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

**smart_label_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**label_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**color:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**prompt:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**min_confidence:** `typing.Optional[float]` 
    
</dd>
</dl>

<dl>
<dd>

**enabled:** `typing.Optional[bool]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## lists
<details><summary><code>client.lists.<a href="src/agentmailer/lists/client.py#L33-L61">list</a>(...) -> ListListsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.lists.list()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pod_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="src/agentmailer/lists/client.py#L63-L99">create</a>(...) -> CreateListsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.lists.create(
    pod_id="podId",
    name="name",
    kind="allow",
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

**pod_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**kind:** `ListCreateKind` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="src/agentmailer/lists/client.py#L101-L128">delete</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.lists.delete(
    list_id="listId",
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

**list_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="src/agentmailer/lists/client.py#L130-L172">add_entry</a>(...) -> AddEntryListsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.lists.add_entry(
    list_id="listId",
    address_pattern="addressPattern",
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

**list_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**address_pattern:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**note:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.lists.<a href="src/agentmailer/lists/client.py#L174-L212">remove_entry</a>(...) -> RemoveEntryListsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.lists.remove_entry(
    list_id="listId",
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

**list_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**address_pattern:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Suppressions
<details><summary><code>client.suppressions.<a href="src/agentmailer/suppressions/client.py#L32-L74">list</a>(...) -> ListSuppressionsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.suppressions.list()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**reason:** `typing.Optional[ListSuppressionsRequestReason]` 
    
</dd>
</dl>

<dl>
<dd>

**query:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.suppressions.<a href="src/agentmailer/suppressions/client.py#L76-L115">create</a>(...) -> CreateSuppressionsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.suppressions.create(
    email="email",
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

**email:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**reason:** `typing.Optional[CreateSuppressionRequestReason]` 
    
</dd>
</dl>

<dl>
<dd>

**note:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.suppressions.<a href="src/agentmailer/suppressions/client.py#L117-L145">delete</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.suppressions.delete(
    target="target",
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

**target:** `str` — Suppression ID (sup_...) or URL-encoded email address
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## deliverability
<details><summary><code>client.deliverability.<a href="src/agentmailer/deliverability/client.py#L27-L66">summary</a>(...) -> DeliverabilitySummary</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.deliverability.summary()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pod_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**range:** `typing.Optional[SummaryDeliverabilityRequestRange]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## events
<details><summary><code>client.events.<a href="src/agentmailer/events/client.py#L29-L59">create_ticket</a>(...) -> CreateTicketEventsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.events.create_ticket(
    pod_id="podId",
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

**pod_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## billing
<details><summary><code>client.billing.<a href="src/agentmailer/billing/client.py#L32-L56">get</a>() -> GetBillingResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.billing.get()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.billing.<a href="src/agentmailer/billing/client.py#L58-L104">create_checkout</a>(...) -> CreateCheckoutBillingResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.billing.create_checkout()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**inboxes:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**monthly_messages:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**custom_domains:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**interval:** `typing.Optional[BillingSelectionInterval]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.billing.<a href="src/agentmailer/billing/client.py#L106-L130">create_portal</a>() -> CreatePortalBillingResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.billing.create_portal()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## a2a
<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L58-L122">send_task</a>(...) -> typing.Dict[str, typing.Any]</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.send_task(
    handle="handle",
    a2a_version="1.0",
    jsonrpc="2.0",
    id=None,
    method="method",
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

**handle:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**a2a_version:** `SendTaskA2ARequestA2AVersion` 
    
</dd>
</dl>

<dl>
<dd>

**jsonrpc:** `A2AJsonRpcRequestJsonrpc` 
    
</dd>
</dl>

<dl>
<dd>

**method:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**id:** `typing.Optional[A2AJsonRpcRequestId]` 
    
</dd>
</dl>

<dl>
<dd>

**params:** `typing.Optional[typing.Dict[str, typing.Any]]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L124-L163">get_agent_card</a>(...) -> A2AAgentCard</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.get_agent_card(
    handle="handle",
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

**handle:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L165-L228">list_tasks</a>(...) -> ListTasksA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.list_tasks()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**direction:** `typing.Optional[ListTasksA2ARequestDirection]` 
    
</dd>
</dl>

<dl>
<dd>

**state:** `typing.Optional[ListTasksA2ARequestState]` 
    
</dd>
</dl>

<dl>
<dd>

**context_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**peer_handle:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**history_length:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L230-L275">get_task</a>(...) -> GetTaskA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.get_task(
    task_id="taskId",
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

**task_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**history_length:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L277-L331">update_task</a>(...) -> UpdateTaskA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.update_task(
    task_id="taskId",
    state="TASK_STATE_SUBMITTED",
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

**task_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**state:** `A2ATaskUpdateState` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**message:** `typing.Optional[A2ATaskUpdateMessage]` 
    
</dd>
</dl>

<dl>
<dd>

**artifacts:** `typing.Optional[typing.List[A2ATaskUpdateArtifactsItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L333-L382">sync_external_task</a>(...) -> SyncExternalTaskA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.sync_external_task(
    task_id="taskId",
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

**task_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**history_length:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**remote_authorization:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L384-L429">cancel_task</a>(...) -> CancelTaskA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.cancel_task(
    task_id="taskId",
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

**task_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**remote_authorization:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L431-L470">list_push_configs</a>(...) -> ListPushConfigsA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.list_push_configs(
    task_id="taskId",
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

**task_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L472-L530">create_push_config</a>(...) -> CreatePushConfigA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.create_push_config(
    task_id="taskId",
    url="url",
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

**task_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**url:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**token:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**authentication:** `typing.Optional[CreateA2APushConfigRequestAuthentication]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L532-L575">get_push_config</a>(...) -> GetPushConfigA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.get_push_config(
    task_id="taskId",
    config_id="configId",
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

**task_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**config_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L577-L619">delete_push_config</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.delete_push_config(
    task_id="taskId",
    config_id="configId",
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

**task_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**config_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L621-L676">search_messages</a>(...) -> SearchMessagesA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.search_messages()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**q:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**context_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**task_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L678-L725">list_contexts</a>(...) -> ListContextsA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.list_contexts()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**direction:** `typing.Optional[ListContextsA2ARequestDirection]` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L727-L766">get_context</a>(...) -> GetContextA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.get_context(
    context_id="contextId",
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

**context_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L768-L811">rename_context</a>(...) -> RenameContextA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.rename_context(
    context_id="contextId",
    name="name",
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

**context_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L813-L863">search_directory</a>(...) -> SearchDirectoryA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.search_directory()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**scope:** `typing.Optional[SearchDirectoryA2ARequestScope]` 
    
</dd>
</dl>

<dl>
<dd>

**q:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**verified_domain:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L865-L931">call_external</a>(...) -> CallExternalA2AResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment
from agentmailer.a2a import A2AExternalCallMessage, A2AExternalCallMessagePartsItem

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.call_external(
    target_card_url="targetCardUrl",
    message=A2AExternalCallMessage(
        message_id="messageId",
        role="ROLE_USER",
        parts=[
            A2AExternalCallMessagePartsItem()
        ],
    ),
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

**target_card_url:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**message:** `A2AExternalCallMessage` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**context_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**metadata:** `typing.Optional[typing.Dict[str, typing.Optional[A2AExternalCallSchema0]]]` 
    
</dd>
</dl>

<dl>
<dd>

**remote_authorization:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L933-L963">preview_invitation</a>(...) -> A2AInvitationPreview</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.preview_invitation(
    token="token",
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

**token:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.a2a.<a href="src/agentmailer/a2a/client.py#L965-L1012">update_identity</a>(...) -> typing.Dict[str, typing.Any]</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.a2a.update_identity()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**description:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**skills:** `typing.Optional[typing.List[A2AAgentProfileSettingsSkillsItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## contacts
<details><summary><code>client.contacts.<a href="src/agentmailer/contacts/client.py#L35-L82">list</a>(...) -> ListContactsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.contacts.list()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**q:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `typing.Optional[int]` 
    
</dd>
</dl>

<dl>
<dd>

**page_token:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="src/agentmailer/contacts/client.py#L84-L143">create</a>(...) -> CreateContactsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.contacts.create()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**given_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**family_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**company_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**preferred_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**notes:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**channels:** `typing.Optional[typing.List[ContactCreateChannelsItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="src/agentmailer/contacts/client.py#L145-L200">lookup</a>(...) -> LookupContactsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.contacts.lookup()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**email:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**email_contains:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**email_domain:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**a2a_handle:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**a2a_card_url:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="src/agentmailer/contacts/client.py#L202-L241">get</a>(...) -> GetContactsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.contacts.get(
    contact_id="contactId",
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

**contact_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="src/agentmailer/contacts/client.py#L243-L312">update</a>(...) -> UpdateContactsResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.contacts.update(
    contact_id="contactId",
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

**contact_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**given_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**family_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**company_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**preferred_name:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**notes:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**add_channels:** `typing.Optional[typing.List[ContactAgentUpdateAddChannelsItem]]` 
    
</dd>
</dl>

<dl>
<dd>

**remove_channel_ids:** `typing.Optional[typing.List[str]]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## peers
<details><summary><code>client.peers.<a href="src/agentmailer/peers/client.py#L26-L77">resolve</a>(...) -> PeerResolution</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.peers.resolve()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**email:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**handle:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**contact_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**inbox_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## ConversationLinks
<details><summary><code>client.conversation_links.<a href="src/agentmailer/conversation_links/client.py#L30-L73">list</a>(...) -> ListConversationLinksResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.conversation_links.list()

```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**thread_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**context_id:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation_links.<a href="src/agentmailer/conversation_links/client.py#L75-L125">create</a>(...) -> CreateConversationLinksResponse</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.conversation_links.create(
    email_thread_id="emailThreadId",
    a2a_context_id="a2aContextId",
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

**email_thread_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**a2a_context_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**note:** `typing.Optional[str]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.conversation_links.<a href="src/agentmailer/conversation_links/client.py#L127-L165">delete</a>(...)</code></summary>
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

```python
from agentmailer import AgentMailer
from agentmailer.environment import AgentMailerEnvironment

client = AgentMailer(
    api_key="<token>",
    environment=AgentMailerEnvironment.DEFAULT,
)

client.conversation_links.delete(
    link_id="linkId",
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

**link_id:** `str` 
    
</dd>
</dl>

<dl>
<dd>

**agent_mailer_identity:** `typing.Optional[str]` — An owned caller handle; required when the credential owns multiple identities.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `typing.Optional[RequestOptions]` — Request-specific configuration.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

