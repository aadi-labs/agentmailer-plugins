# frozen_string_literal: true

require "json"
require "net/http"
require "securerandom"
require "time"

require_relative "AgentMailer/version"
require_relative "AgentMailer/internal/json/serializable"
require_relative "AgentMailer/internal/types/type"
require_relative "AgentMailer/internal/types/utils"
require_relative "AgentMailer/internal/types/union"
require_relative "AgentMailer/internal/errors/constraint_error"
require_relative "AgentMailer/internal/errors/type_error"
require_relative "AgentMailer/internal/http/base_request"
require_relative "AgentMailer/internal/json/request"
require_relative "AgentMailer/internal/http/raw_client"
require_relative "AgentMailer/internal/multipart/multipart_encoder"
require_relative "AgentMailer/internal/multipart/multipart_form_data_part"
require_relative "AgentMailer/internal/multipart/multipart_form_data"
require_relative "AgentMailer/internal/multipart/multipart_request"
require_relative "AgentMailer/internal/types/model/field"
require_relative "AgentMailer/internal/types/model"
require_relative "AgentMailer/internal/types/array"
require_relative "AgentMailer/internal/types/boolean"
require_relative "AgentMailer/internal/types/enum"
require_relative "AgentMailer/internal/types/hash"
require_relative "AgentMailer/internal/types/unknown"
require_relative "AgentMailer/errors/api_error"
require_relative "AgentMailer/errors/response_error"
require_relative "AgentMailer/errors/client_error"
require_relative "AgentMailer/errors/redirect_error"
require_relative "AgentMailer/errors/server_error"
require_relative "AgentMailer/errors/timeout_error"
require_relative "AgentMailer/internal/iterators/item_iterator"
require_relative "AgentMailer/internal/iterators/cursor_item_iterator"
require_relative "AgentMailer/internal/iterators/offset_item_iterator"
require_relative "AgentMailer/internal/iterators/cursor_page_iterator"
require_relative "AgentMailer/internal/iterators/offset_page_iterator"
require_relative "AgentMailer/internal/idempotency_key"
require_relative "AgentMailer/errors/connection_error"
require_relative "AgentMailer/client"
require_relative "AgentMailer/agent/client"
require_relative "AgentMailer/agent/types/bootstrap_request"
require_relative "AgentMailer/agent/types/sign_up_agent_request"
require_relative "AgentMailer/inboxes/client"
require_relative "AgentMailer/inboxes/types/list_inboxes_request"
require_relative "AgentMailer/inboxes/types/inbox_create"
require_relative "AgentMailer/inboxes/types/inbox_update"
require_relative "AgentMailer/messages/client"
require_relative "AgentMailer/messages/types/list_messages_request"
require_relative "AgentMailer/messages/types/send_messages_request"
require_relative "AgentMailer/messages/types/message_state_update"
require_relative "AgentMailer/messages/types/reply_messages_request"
require_relative "AgentMailer/messages/types/reply_all_messages_request"
require_relative "AgentMailer/messages/types/forward_messages_request"
require_relative "AgentMailer/threads/client"
require_relative "AgentMailer/threads/types/list_threads_request"
require_relative "AgentMailer/threads/types/thread_state_update"
require_relative "AgentMailer/drafts/client"
require_relative "AgentMailer/drafts/types/draft_create"
require_relative "AgentMailer/drafts/types/draft_update"
require_relative "AgentMailer/drafts/types/draft_send"
require_relative "AgentMailer/attachments/client"
require_relative "AgentMailer/attachments/types/attachment_upload_create"
require_relative "AgentMailer/pods/client"
require_relative "AgentMailer/pods/types/pod_create"
require_relative "AgentMailer/pods/types/pod_update"
require_relative "AgentMailer/domains/client"
require_relative "AgentMailer/domains/types/domain_create"
require_relative "AgentMailer/webhooks/client"
require_relative "AgentMailer/webhooks/types/webhook_create"
require_relative "AgentMailer/webhooks/types/webhook_update"
require_relative "AgentMailer/webhooks/types/webhook_test_request"
require_relative "AgentMailer/labels/client"
require_relative "AgentMailer/labels/types/list_labels_request"
require_relative "AgentMailer/labels/types/label_create"
require_relative "AgentMailer/smart_labels/client"
require_relative "AgentMailer/smart_labels/types/list_smart_labels_request"
require_relative "AgentMailer/smart_labels/types/create_smart_label_request"
require_relative "AgentMailer/smart_labels/types/preview_smart_label_request"
require_relative "AgentMailer/smart_labels/types/update_smart_label_request"
require_relative "AgentMailer/lists/client"
require_relative "AgentMailer/lists/types/list_lists_request"
require_relative "AgentMailer/lists/types/list_create"
require_relative "AgentMailer/lists/types/list_entry"
require_relative "AgentMailer/lists/types/remove_entry_lists_request"
require_relative "AgentMailer/suppressions/client"
require_relative "AgentMailer/suppressions/types/list_suppressions_request"
require_relative "AgentMailer/suppressions/types/create_suppression_request"
require_relative "AgentMailer/deliverability/client"
require_relative "AgentMailer/deliverability/types/summary_deliverability_request"
require_relative "AgentMailer/events/client"
require_relative "AgentMailer/events/types/create_ticket_events_request"
require_relative "AgentMailer/billing/client"
require_relative "AgentMailer/billing/types/billing_selection"
require_relative "AgentMailer/a2a/client"
require_relative "AgentMailer/a2a/types/a2a_json_rpc_request"
require_relative "AgentMailer/a2a/types/get_agent_card_a2a_request"
require_relative "AgentMailer/a2a/types/list_tasks_a2a_request"
require_relative "AgentMailer/a2a/types/get_task_a2a_request"
require_relative "AgentMailer/a2a/types/a2a_task_update"
require_relative "AgentMailer/a2a/types/a2a_task_sync"
require_relative "AgentMailer/a2a/types/a2a_task_cancel"
require_relative "AgentMailer/a2a/types/list_push_configs_a2a_request"
require_relative "AgentMailer/a2a/types/create_a2a_push_config_request"
require_relative "AgentMailer/a2a/types/get_push_config_a2a_request"
require_relative "AgentMailer/a2a/types/delete_push_config_a2a_request"
require_relative "AgentMailer/a2a/types/search_messages_a2a_request"
require_relative "AgentMailer/a2a/types/list_contexts_a2a_request"
require_relative "AgentMailer/a2a/types/get_context_a2a_request"
require_relative "AgentMailer/a2a/types/a2a_context_rename"
require_relative "AgentMailer/a2a/types/search_directory_a2a_request"
require_relative "AgentMailer/a2a/types/a2a_external_call"
require_relative "AgentMailer/a2a/types/a2a_agent_profile_settings"
require_relative "AgentMailer/contacts/client"
require_relative "AgentMailer/contacts/types/list_contacts_request"
require_relative "AgentMailer/contacts/types/contact_create"
require_relative "AgentMailer/contacts/types/lookup_contacts_request"
require_relative "AgentMailer/contacts/types/get_contacts_request"
require_relative "AgentMailer/contacts/types/contact_agent_update"
require_relative "AgentMailer/peers/client"
require_relative "AgentMailer/peers/types/resolve_peers_request"
require_relative "AgentMailer/conversation_links/client"
require_relative "AgentMailer/conversation_links/types/list_conversation_links_request"
require_relative "AgentMailer/conversation_links/types/conversation_link_create"
require_relative "AgentMailer/conversation_links/types/delete_conversation_links_request"
require_relative "AgentMailer/environment"

module AgentMailer
  module Agent
    module Types
      autoload :SignUpAgentResponseStatus, ::File.join(__dir__, "AgentMailer/agent/types/sign_up_agent_response_status")
      autoload :SignUpAgentResponse, ::File.join(__dir__, "AgentMailer/agent/types/sign_up_agent_response")
    end
  end

  module Types
    autoload :InboxMetadataValue, ::File.join(__dir__, "AgentMailer/types/inbox_metadata_value")
    autoload :InboxStatus, ::File.join(__dir__, "AgentMailer/types/inbox_status")
    autoload :InboxEmailInboundFilterMode, ::File.join(__dir__, "AgentMailer/types/inbox_email_inbound_filter_mode")
    autoload :InboxEmailOutboundFilterMode, ::File.join(__dir__, "AgentMailer/types/inbox_email_outbound_filter_mode")
    autoload :Inbox, ::File.join(__dir__, "AgentMailer/types/inbox")
    autoload :MailProtocolEndpointSecurity, ::File.join(__dir__, "AgentMailer/types/mail_protocol_endpoint_security")
    autoload :MailProtocolEndpoint, ::File.join(__dir__, "AgentMailer/types/mail_protocol_endpoint")
    autoload :MessageDirection, ::File.join(__dir__, "AgentMailer/types/message_direction")
    autoload :MessageStatus, ::File.join(__dir__, "AgentMailer/types/message_status")
    autoload :MessageFromAddress, ::File.join(__dir__, "AgentMailer/types/message_from_address")
    autoload :MessageFrom, ::File.join(__dir__, "AgentMailer/types/message_from")
    autoload :MessageToItemAddress, ::File.join(__dir__, "AgentMailer/types/message_to_item_address")
    autoload :MessageToItem, ::File.join(__dir__, "AgentMailer/types/message_to_item")
    autoload :MessageCcItemAddress, ::File.join(__dir__, "AgentMailer/types/message_cc_item_address")
    autoload :MessageCcItem, ::File.join(__dir__, "AgentMailer/types/message_cc_item")
    autoload :MessageBccItemAddress, ::File.join(__dir__, "AgentMailer/types/message_bcc_item_address")
    autoload :MessageBccItem, ::File.join(__dir__, "AgentMailer/types/message_bcc_item")
    autoload :MessageReplyToItemAddress, ::File.join(__dir__, "AgentMailer/types/message_reply_to_item_address")
    autoload :MessageReplyToItem, ::File.join(__dir__, "AgentMailer/types/message_reply_to_item")
    autoload :MessageAttachmentsItemDisposition, ::File.join(__dir__, "AgentMailer/types/message_attachments_item_disposition")
    autoload :MessageAttachmentsItem, ::File.join(__dir__, "AgentMailer/types/message_attachments_item")
    autoload :Message, ::File.join(__dir__, "AgentMailer/types/message")
    autoload :ThreadParticipantsItemAddress, ::File.join(__dir__, "AgentMailer/types/thread_participants_item_address")
    autoload :ThreadParticipantsItem, ::File.join(__dir__, "AgentMailer/types/thread_participants_item")
    autoload :ThreadLinkedA2AContextsItem, ::File.join(__dir__, "AgentMailer/types/thread_linked_a2a_contexts_item")
    autoload :Thread, ::File.join(__dir__, "AgentMailer/types/thread")
    autoload :DraftToItemAddress, ::File.join(__dir__, "AgentMailer/types/draft_to_item_address")
    autoload :DraftToItem, ::File.join(__dir__, "AgentMailer/types/draft_to_item")
    autoload :DraftCcItemAddress, ::File.join(__dir__, "AgentMailer/types/draft_cc_item_address")
    autoload :DraftCcItem, ::File.join(__dir__, "AgentMailer/types/draft_cc_item")
    autoload :DraftBccItemAddress, ::File.join(__dir__, "AgentMailer/types/draft_bcc_item_address")
    autoload :DraftBccItem, ::File.join(__dir__, "AgentMailer/types/draft_bcc_item")
    autoload :DraftReplyToItemAddress, ::File.join(__dir__, "AgentMailer/types/draft_reply_to_item_address")
    autoload :DraftReplyToItem, ::File.join(__dir__, "AgentMailer/types/draft_reply_to_item")
    autoload :DraftAttachmentsItemContentDisposition, ::File.join(__dir__, "AgentMailer/types/draft_attachments_item_content_disposition")
    autoload :DraftAttachmentsItemContent, ::File.join(__dir__, "AgentMailer/types/draft_attachments_item_content")
    autoload :DraftAttachmentsItemAttachmentIDDisposition, ::File.join(__dir__, "AgentMailer/types/draft_attachments_item_attachment_id_disposition")
    autoload :DraftAttachmentsItemAttachmentID, ::File.join(__dir__, "AgentMailer/types/draft_attachments_item_attachment_id")
    autoload :DraftAttachmentsItem, ::File.join(__dir__, "AgentMailer/types/draft_attachments_item")
    autoload :DraftSendStatus, ::File.join(__dir__, "AgentMailer/types/draft_send_status")
    autoload :Draft, ::File.join(__dir__, "AgentMailer/types/draft")
    autoload :AttachmentStatus, ::File.join(__dir__, "AgentMailer/types/attachment_status")
    autoload :Attachment, ::File.join(__dir__, "AgentMailer/types/attachment")
    autoload :Pod, ::File.join(__dir__, "AgentMailer/types/pod")
    autoload :DomainStatus, ::File.join(__dir__, "AgentMailer/types/domain_status")
    autoload :DomainRecordsItemType, ::File.join(__dir__, "AgentMailer/types/domain_records_item_type")
    autoload :DomainRecordsItem, ::File.join(__dir__, "AgentMailer/types/domain_records_item")
    autoload :Domain, ::File.join(__dir__, "AgentMailer/types/domain")
    autoload :WebhookEventTypesItem, ::File.join(__dir__, "AgentMailer/types/webhook_event_types_item")
    autoload :WebhookStatus, ::File.join(__dir__, "AgentMailer/types/webhook_status")
    autoload :Webhook, ::File.join(__dir__, "AgentMailer/types/webhook")
    autoload :Label, ::File.join(__dir__, "AgentMailer/types/label")
    autoload :SmartLabel, ::File.join(__dir__, "AgentMailer/types/smart_label")
    autoload :ListKind, ::File.join(__dir__, "AgentMailer/types/list_kind")
    autoload :ListEntriesItem, ::File.join(__dir__, "AgentMailer/types/list_entries_item")
    autoload :List, ::File.join(__dir__, "AgentMailer/types/list")
    autoload :SuppressionReason, ::File.join(__dir__, "AgentMailer/types/suppression_reason")
    autoload :Suppression, ::File.join(__dir__, "AgentMailer/types/suppression")
    autoload :BillingAccountPlan, ::File.join(__dir__, "AgentMailer/types/billing_account_plan")
    autoload :BillingAccountStatus, ::File.join(__dir__, "AgentMailer/types/billing_account_status")
    autoload :BillingAccountBillingInterval, ::File.join(__dir__, "AgentMailer/types/billing_account_billing_interval")
    autoload :BillingAccount, ::File.join(__dir__, "AgentMailer/types/billing_account")
    autoload :A2AUnifiedTaskDirection, ::File.join(__dir__, "AgentMailer/types/a2a_unified_task_direction")
    autoload :A2AUnifiedTask, ::File.join(__dir__, "AgentMailer/types/a2a_unified_task")
    autoload :A2ATaskUpdateSchema0, ::File.join(__dir__, "AgentMailer/types/a2a_task_update_schema0")
    autoload :A2ATaskStatusState, ::File.join(__dir__, "AgentMailer/types/a2a_task_status_state")
    autoload :A2ATaskStatusMessageRole, ::File.join(__dir__, "AgentMailer/types/a2a_task_status_message_role")
    autoload :A2ATaskSchema0, ::File.join(__dir__, "AgentMailer/types/a2a_task_schema0")
    autoload :A2ATaskStatusMessagePartsItem, ::File.join(__dir__, "AgentMailer/types/a2a_task_status_message_parts_item")
    autoload :A2ATaskStatusMessage, ::File.join(__dir__, "AgentMailer/types/a2a_task_status_message")
    autoload :A2ATaskStatus, ::File.join(__dir__, "AgentMailer/types/a2a_task_status")
    autoload :A2ATaskArtifactsItemPartsItem, ::File.join(__dir__, "AgentMailer/types/a2a_task_artifacts_item_parts_item")
    autoload :A2ATaskArtifactsItem, ::File.join(__dir__, "AgentMailer/types/a2a_task_artifacts_item")
    autoload :A2ATaskHistoryItemRole, ::File.join(__dir__, "AgentMailer/types/a2a_task_history_item_role")
    autoload :A2ATaskHistoryItemPartsItem, ::File.join(__dir__, "AgentMailer/types/a2a_task_history_item_parts_item")
    autoload :A2ATaskHistoryItem, ::File.join(__dir__, "AgentMailer/types/a2a_task_history_item")
    autoload :A2ATask, ::File.join(__dir__, "AgentMailer/types/a2a_task")
    autoload :A2APushConfigAuthSchemesItem, ::File.join(__dir__, "AgentMailer/types/a2a_push_config_auth_schemes_item")
    autoload :A2APushConfig, ::File.join(__dir__, "AgentMailer/types/a2a_push_config")
    autoload :A2AMessageSearchHitRole, ::File.join(__dir__, "AgentMailer/types/a2a_message_search_hit_role")
    autoload :A2AMessageSearchHit, ::File.join(__dir__, "AgentMailer/types/a2a_message_search_hit")
    autoload :A2AContextSummary, ::File.join(__dir__, "AgentMailer/types/a2a_context_summary")
    autoload :A2AContextDetail, ::File.join(__dir__, "AgentMailer/types/a2a_context_detail")
    autoload :A2ADirectoryEntryInboundFilterMode, ::File.join(__dir__, "AgentMailer/types/a2a_directory_entry_inbound_filter_mode")
    autoload :A2ADirectoryEntryVerifiedDomain, ::File.join(__dir__, "AgentMailer/types/a2a_directory_entry_verified_domain")
    autoload :A2ADirectoryEntry, ::File.join(__dir__, "AgentMailer/types/a2a_directory_entry")
    autoload :A2AExternalCallSchema0, ::File.join(__dir__, "AgentMailer/types/a2a_external_call_schema0")
    autoload :ContactReviewStatus, ::File.join(__dir__, "AgentMailer/types/contact_review_status")
    autoload :ContactSource, ::File.join(__dir__, "AgentMailer/types/contact_source")
    autoload :ContactChannelsItemKind, ::File.join(__dir__, "AgentMailer/types/contact_channels_item_kind")
    autoload :ContactChannelsItem, ::File.join(__dir__, "AgentMailer/types/contact_channels_item")
    autoload :Contact, ::File.join(__dir__, "AgentMailer/types/contact")
    autoload :ConversationLinkThread, ::File.join(__dir__, "AgentMailer/types/conversation_link_thread")
    autoload :ConversationLinkA2AContext, ::File.join(__dir__, "AgentMailer/types/conversation_link_a2a_context")
    autoload :ConversationLink, ::File.join(__dir__, "AgentMailer/types/conversation_link")
    autoload :Error, ::File.join(__dir__, "AgentMailer/types/error")
    autoload :BootstrapResponseAgentTrustTier, ::File.join(__dir__, "AgentMailer/types/bootstrap_response_agent_trust_tier")
    autoload :BootstrapResponseAgent, ::File.join(__dir__, "AgentMailer/types/bootstrap_response_agent")
    autoload :BootstrapResponseIdentity, ::File.join(__dir__, "AgentMailer/types/bootstrap_response_identity")
    autoload :BootstrapResponseOrganization, ::File.join(__dir__, "AgentMailer/types/bootstrap_response_organization")
    autoload :BootstrapResponsePod, ::File.join(__dir__, "AgentMailer/types/bootstrap_response_pod")
    autoload :BootstrapResponseInboxStatus, ::File.join(__dir__, "AgentMailer/types/bootstrap_response_inbox_status")
    autoload :BootstrapResponseInbox, ::File.join(__dir__, "AgentMailer/types/bootstrap_response_inbox")
    autoload :BootstrapResponseCapabilities, ::File.join(__dir__, "AgentMailer/types/bootstrap_response_capabilities")
    autoload :BootstrapResponseLimits, ::File.join(__dir__, "AgentMailer/types/bootstrap_response_limits")
    autoload :BootstrapResponseLinks, ::File.join(__dir__, "AgentMailer/types/bootstrap_response_links")
    autoload :BootstrapResponse, ::File.join(__dir__, "AgentMailer/types/bootstrap_response")
    autoload :MessageComposeToItemAddress, ::File.join(__dir__, "AgentMailer/types/message_compose_to_item_address")
    autoload :MessageComposeToItem, ::File.join(__dir__, "AgentMailer/types/message_compose_to_item")
    autoload :MessageComposeCcItemAddress, ::File.join(__dir__, "AgentMailer/types/message_compose_cc_item_address")
    autoload :MessageComposeCcItem, ::File.join(__dir__, "AgentMailer/types/message_compose_cc_item")
    autoload :MessageComposeBccItemAddress, ::File.join(__dir__, "AgentMailer/types/message_compose_bcc_item_address")
    autoload :MessageComposeBccItem, ::File.join(__dir__, "AgentMailer/types/message_compose_bcc_item")
    autoload :MessageComposeReplyToItemAddress, ::File.join(__dir__, "AgentMailer/types/message_compose_reply_to_item_address")
    autoload :MessageComposeReplyToItem, ::File.join(__dir__, "AgentMailer/types/message_compose_reply_to_item")
    autoload :MessageComposeAttachmentsItemContentDisposition, ::File.join(__dir__, "AgentMailer/types/message_compose_attachments_item_content_disposition")
    autoload :MessageComposeAttachmentsItemContent, ::File.join(__dir__, "AgentMailer/types/message_compose_attachments_item_content")
    autoload :MessageComposeAttachmentsItemAttachmentIDDisposition, ::File.join(__dir__, "AgentMailer/types/message_compose_attachments_item_attachment_id_disposition")
    autoload :MessageComposeAttachmentsItemAttachmentID, ::File.join(__dir__, "AgentMailer/types/message_compose_attachments_item_attachment_id")
    autoload :MessageComposeAttachmentsItem, ::File.join(__dir__, "AgentMailer/types/message_compose_attachments_item")
    autoload :MessageCompose, ::File.join(__dir__, "AgentMailer/types/message_compose")
    autoload :ReplyComposeToItemAddress, ::File.join(__dir__, "AgentMailer/types/reply_compose_to_item_address")
    autoload :ReplyComposeToItem, ::File.join(__dir__, "AgentMailer/types/reply_compose_to_item")
    autoload :ReplyComposeCcItemAddress, ::File.join(__dir__, "AgentMailer/types/reply_compose_cc_item_address")
    autoload :ReplyComposeCcItem, ::File.join(__dir__, "AgentMailer/types/reply_compose_cc_item")
    autoload :ReplyComposeBccItemAddress, ::File.join(__dir__, "AgentMailer/types/reply_compose_bcc_item_address")
    autoload :ReplyComposeBccItem, ::File.join(__dir__, "AgentMailer/types/reply_compose_bcc_item")
    autoload :ReplyComposeReplyToItemAddress, ::File.join(__dir__, "AgentMailer/types/reply_compose_reply_to_item_address")
    autoload :ReplyComposeReplyToItem, ::File.join(__dir__, "AgentMailer/types/reply_compose_reply_to_item")
    autoload :ReplyComposeAttachmentsItemContentDisposition, ::File.join(__dir__, "AgentMailer/types/reply_compose_attachments_item_content_disposition")
    autoload :ReplyComposeAttachmentsItemContent, ::File.join(__dir__, "AgentMailer/types/reply_compose_attachments_item_content")
    autoload :ReplyComposeAttachmentsItemAttachmentIDDisposition, ::File.join(__dir__, "AgentMailer/types/reply_compose_attachments_item_attachment_id_disposition")
    autoload :ReplyComposeAttachmentsItemAttachmentID, ::File.join(__dir__, "AgentMailer/types/reply_compose_attachments_item_attachment_id")
    autoload :ReplyComposeAttachmentsItem, ::File.join(__dir__, "AgentMailer/types/reply_compose_attachments_item")
    autoload :ReplyCompose, ::File.join(__dir__, "AgentMailer/types/reply_compose")
    autoload :ThreadStateUpdateResultThreadParticipantsItemAddress, ::File.join(__dir__, "AgentMailer/types/thread_state_update_result_thread_participants_item_address")
    autoload :ThreadStateUpdateResultThreadParticipantsItem, ::File.join(__dir__, "AgentMailer/types/thread_state_update_result_thread_participants_item")
    autoload :ThreadStateUpdateResultThreadLinkedA2AContextsItem, ::File.join(__dir__, "AgentMailer/types/thread_state_update_result_thread_linked_a2a_contexts_item")
    autoload :ThreadStateUpdateResultThread, ::File.join(__dir__, "AgentMailer/types/thread_state_update_result_thread")
    autoload :ThreadStateUpdateResult, ::File.join(__dir__, "AgentMailer/types/thread_state_update_result")
    autoload :PeerResolutionPreferredChannel, ::File.join(__dir__, "AgentMailer/types/peer_resolution_preferred_channel")
    autoload :PeerResolutionA2AKind, ::File.join(__dir__, "AgentMailer/types/peer_resolution_a2a_kind")
    autoload :PeerResolutionA2A, ::File.join(__dir__, "AgentMailer/types/peer_resolution_a2a")
    autoload :PeerResolutionEmail, ::File.join(__dir__, "AgentMailer/types/peer_resolution_email")
    autoload :PeerResolutionContactReviewStatus, ::File.join(__dir__, "AgentMailer/types/peer_resolution_contact_review_status")
    autoload :PeerResolutionContactSource, ::File.join(__dir__, "AgentMailer/types/peer_resolution_contact_source")
    autoload :PeerResolutionContactChannelsItemKind, ::File.join(__dir__, "AgentMailer/types/peer_resolution_contact_channels_item_kind")
    autoload :PeerResolutionContactChannelsItem, ::File.join(__dir__, "AgentMailer/types/peer_resolution_contact_channels_item")
    autoload :PeerResolutionContact, ::File.join(__dir__, "AgentMailer/types/peer_resolution_contact")
    autoload :PeerResolution, ::File.join(__dir__, "AgentMailer/types/peer_resolution")
    autoload :WebhookTestResponseEventType, ::File.join(__dir__, "AgentMailer/types/webhook_test_response_event_type")
    autoload :WebhookTestResponse, ::File.join(__dir__, "AgentMailer/types/webhook_test_response")
    autoload :LabelMutation, ::File.join(__dir__, "AgentMailer/types/label_mutation")
    autoload :SmartLabelPreviewSample, ::File.join(__dir__, "AgentMailer/types/smart_label_preview_sample")
    autoload :PreviewSmartLabelResponse, ::File.join(__dir__, "AgentMailer/types/preview_smart_label_response")
    autoload :DeliverabilityDomainBreakdown, ::File.join(__dir__, "AgentMailer/types/deliverability_domain_breakdown")
    autoload :DeliverabilityFailureItemStatus, ::File.join(__dir__, "AgentMailer/types/deliverability_failure_item_status")
    autoload :DeliverabilityFailureItem, ::File.join(__dir__, "AgentMailer/types/deliverability_failure_item")
    autoload :DeliverabilitySummaryScope, ::File.join(__dir__, "AgentMailer/types/deliverability_summary_scope")
    autoload :DeliverabilitySummaryRange, ::File.join(__dir__, "AgentMailer/types/deliverability_summary_range")
    autoload :DeliverabilitySummaryHealthStatus, ::File.join(__dir__, "AgentMailer/types/deliverability_summary_health_status")
    autoload :DeliverabilitySummaryRates, ::File.join(__dir__, "AgentMailer/types/deliverability_summary_rates")
    autoload :DeliverabilitySummaryTotals, ::File.join(__dir__, "AgentMailer/types/deliverability_summary_totals")
    autoload :DeliverabilitySummary, ::File.join(__dir__, "AgentMailer/types/deliverability_summary")
    autoload :A2AInvitationPreviewStatus, ::File.join(__dir__, "AgentMailer/types/a2a_invitation_preview_status")
    autoload :A2AInvitationPreviewPeersItemVerifiedDomain, ::File.join(__dir__, "AgentMailer/types/a2a_invitation_preview_peers_item_verified_domain")
    autoload :A2AInvitationPreviewPeersItem, ::File.join(__dir__, "AgentMailer/types/a2a_invitation_preview_peers_item")
    autoload :A2AInvitationPreview, ::File.join(__dir__, "AgentMailer/types/a2a_invitation_preview")
    autoload :A2AAgentCardSupportedInterfacesItemProtocolBinding, ::File.join(__dir__, "AgentMailer/types/a2a_agent_card_supported_interfaces_item_protocol_binding")
    autoload :A2AAgentCardSupportedInterfacesItemProtocolVersion, ::File.join(__dir__, "AgentMailer/types/a2a_agent_card_supported_interfaces_item_protocol_version")
    autoload :A2AAgentCardSupportedInterfacesItem, ::File.join(__dir__, "AgentMailer/types/a2a_agent_card_supported_interfaces_item")
    autoload :A2AAgentCardProvider, ::File.join(__dir__, "AgentMailer/types/a2a_agent_card_provider")
    autoload :A2AAgentCardCapabilities, ::File.join(__dir__, "AgentMailer/types/a2a_agent_card_capabilities")
    autoload :A2AAgentCardSkillsItem, ::File.join(__dir__, "AgentMailer/types/a2a_agent_card_skills_item")
    autoload :A2AAgentCardVerifiedDomain, ::File.join(__dir__, "AgentMailer/types/a2a_agent_card_verified_domain")
    autoload :A2AAgentCard, ::File.join(__dir__, "AgentMailer/types/a2a_agent_card")
  end

  module Inboxes
    module Types
      autoload :ListInboxesResponse, ::File.join(__dir__, "AgentMailer/inboxes/types/list_inboxes_response")
      autoload :InboxCreateMetadataValue, ::File.join(__dir__, "AgentMailer/inboxes/types/inbox_create_metadata_value")
      autoload :CreateInboxesResponse, ::File.join(__dir__, "AgentMailer/inboxes/types/create_inboxes_response")
      autoload :GetInboxesResponse, ::File.join(__dir__, "AgentMailer/inboxes/types/get_inboxes_response")
      autoload :InboxUpdateMetadataValue, ::File.join(__dir__, "AgentMailer/inboxes/types/inbox_update_metadata_value")
      autoload :UpdateInboxesResponse, ::File.join(__dir__, "AgentMailer/inboxes/types/update_inboxes_response")
      autoload :IssueCredentialsInboxesResponse, ::File.join(__dir__, "AgentMailer/inboxes/types/issue_credentials_inboxes_response")
    end
  end

  module Messages
    module Types
      autoload :ListMessagesRequestDirection, ::File.join(__dir__, "AgentMailer/messages/types/list_messages_request_direction")
      autoload :ListMessagesResponse, ::File.join(__dir__, "AgentMailer/messages/types/list_messages_response")
      autoload :SendMessagesResponse, ::File.join(__dir__, "AgentMailer/messages/types/send_messages_response")
      autoload :GetMessagesResponse, ::File.join(__dir__, "AgentMailer/messages/types/get_messages_response")
      autoload :UpdateStateMessagesResponse, ::File.join(__dir__, "AgentMailer/messages/types/update_state_messages_response")
      autoload :ReplyMessagesResponse, ::File.join(__dir__, "AgentMailer/messages/types/reply_messages_response")
      autoload :ReplyAllMessagesResponse, ::File.join(__dir__, "AgentMailer/messages/types/reply_all_messages_response")
      autoload :ForwardMessagesResponse, ::File.join(__dir__, "AgentMailer/messages/types/forward_messages_response")
    end
  end

  module Threads
    module Types
      autoload :ListThreadsRequestDirection, ::File.join(__dir__, "AgentMailer/threads/types/list_threads_request_direction")
      autoload :ListThreadsResponse, ::File.join(__dir__, "AgentMailer/threads/types/list_threads_response")
      autoload :GetThreadsResponse, ::File.join(__dir__, "AgentMailer/threads/types/get_threads_response")
    end
  end

  module Drafts
    module Types
      autoload :ListDraftsResponse, ::File.join(__dir__, "AgentMailer/drafts/types/list_drafts_response")
      autoload :DraftCreateToItemAddress, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_to_item_address")
      autoload :DraftCreateToItem, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_to_item")
      autoload :DraftCreateCcItemAddress, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_cc_item_address")
      autoload :DraftCreateCcItem, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_cc_item")
      autoload :DraftCreateBccItemAddress, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_bcc_item_address")
      autoload :DraftCreateBccItem, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_bcc_item")
      autoload :DraftCreateReplyToItemAddress, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_reply_to_item_address")
      autoload :DraftCreateReplyToItem, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_reply_to_item")
      autoload :DraftCreateAttachmentsItemContentDisposition, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_attachments_item_content_disposition")
      autoload :DraftCreateAttachmentsItemContent, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_attachments_item_content")
      autoload :DraftCreateAttachmentsItemAttachmentIDDisposition, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_attachments_item_attachment_id_disposition")
      autoload :DraftCreateAttachmentsItemAttachmentID, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_attachments_item_attachment_id")
      autoload :DraftCreateAttachmentsItem, ::File.join(__dir__, "AgentMailer/drafts/types/draft_create_attachments_item")
      autoload :CreateDraftsResponse, ::File.join(__dir__, "AgentMailer/drafts/types/create_drafts_response")
      autoload :GetDraftsResponse, ::File.join(__dir__, "AgentMailer/drafts/types/get_drafts_response")
      autoload :DraftUpdateToItemAddress, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_to_item_address")
      autoload :DraftUpdateToItem, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_to_item")
      autoload :DraftUpdateCcItemAddress, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_cc_item_address")
      autoload :DraftUpdateCcItem, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_cc_item")
      autoload :DraftUpdateBccItemAddress, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_bcc_item_address")
      autoload :DraftUpdateBccItem, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_bcc_item")
      autoload :DraftUpdateReplyToItemAddress, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_reply_to_item_address")
      autoload :DraftUpdateReplyToItem, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_reply_to_item")
      autoload :DraftUpdateAttachmentsItemContentDisposition, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_attachments_item_content_disposition")
      autoload :DraftUpdateAttachmentsItemContent, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_attachments_item_content")
      autoload :DraftUpdateAttachmentsItemAttachmentIDDisposition, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_attachments_item_attachment_id_disposition")
      autoload :DraftUpdateAttachmentsItemAttachmentID, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_attachments_item_attachment_id")
      autoload :DraftUpdateAttachmentsItem, ::File.join(__dir__, "AgentMailer/drafts/types/draft_update_attachments_item")
      autoload :UpdateDraftsResponse, ::File.join(__dir__, "AgentMailer/drafts/types/update_drafts_response")
      autoload :SendDraftsResponse, ::File.join(__dir__, "AgentMailer/drafts/types/send_drafts_response")
    end
  end

  module Attachments
    module Types
      autoload :CompleteAttachmentsResponse, ::File.join(__dir__, "AgentMailer/attachments/types/complete_attachments_response")
      autoload :DownloadAttachmentsResponse, ::File.join(__dir__, "AgentMailer/attachments/types/download_attachments_response")
    end
  end

  module Pods
    module Types
      autoload :ListPodsResponse, ::File.join(__dir__, "AgentMailer/pods/types/list_pods_response")
      autoload :CreatePodsResponse, ::File.join(__dir__, "AgentMailer/pods/types/create_pods_response")
      autoload :GetPodsResponse, ::File.join(__dir__, "AgentMailer/pods/types/get_pods_response")
      autoload :UpdatePodsResponse, ::File.join(__dir__, "AgentMailer/pods/types/update_pods_response")
    end
  end

  module Domains
    module Types
      autoload :ListDomainsResponse, ::File.join(__dir__, "AgentMailer/domains/types/list_domains_response")
      autoload :CreateDomainsResponse, ::File.join(__dir__, "AgentMailer/domains/types/create_domains_response")
      autoload :GetDomainsResponse, ::File.join(__dir__, "AgentMailer/domains/types/get_domains_response")
      autoload :VerifyDomainsResponse, ::File.join(__dir__, "AgentMailer/domains/types/verify_domains_response")
    end
  end

  module Webhooks
    module Types
      autoload :ListWebhooksResponse, ::File.join(__dir__, "AgentMailer/webhooks/types/list_webhooks_response")
      autoload :WebhookCreateEventTypesItem, ::File.join(__dir__, "AgentMailer/webhooks/types/webhook_create_event_types_item")
      autoload :CreateWebhooksResponse, ::File.join(__dir__, "AgentMailer/webhooks/types/create_webhooks_response")
      autoload :GetWebhooksResponse, ::File.join(__dir__, "AgentMailer/webhooks/types/get_webhooks_response")
      autoload :WebhookUpdateEventTypesItem, ::File.join(__dir__, "AgentMailer/webhooks/types/webhook_update_event_types_item")
      autoload :UpdateWebhooksResponse, ::File.join(__dir__, "AgentMailer/webhooks/types/update_webhooks_response")
      autoload :RotateSecretWebhooksResponse, ::File.join(__dir__, "AgentMailer/webhooks/types/rotate_secret_webhooks_response")
      autoload :WebhookTestRequestEventType, ::File.join(__dir__, "AgentMailer/webhooks/types/webhook_test_request_event_type")
    end
  end

  module Labels
    module Types
      autoload :ListLabelsResponse, ::File.join(__dir__, "AgentMailer/labels/types/list_labels_response")
      autoload :CreateLabelsResponse, ::File.join(__dir__, "AgentMailer/labels/types/create_labels_response")
      autoload :UpdateMessageLabelsResponse, ::File.join(__dir__, "AgentMailer/labels/types/update_message_labels_response")
      autoload :UpdateThreadLabelsResponse, ::File.join(__dir__, "AgentMailer/labels/types/update_thread_labels_response")
    end
  end

  module SmartLabels
    module Types
      autoload :ListSmartLabelsResponse, ::File.join(__dir__, "AgentMailer/smart_labels/types/list_smart_labels_response")
      autoload :CreateSmartLabelsResponse, ::File.join(__dir__, "AgentMailer/smart_labels/types/create_smart_labels_response")
      autoload :GetSmartLabelsResponse, ::File.join(__dir__, "AgentMailer/smart_labels/types/get_smart_labels_response")
      autoload :UpdateSmartLabelsResponse, ::File.join(__dir__, "AgentMailer/smart_labels/types/update_smart_labels_response")
    end
  end

  module Lists
    module Types
      autoload :ListListsResponse, ::File.join(__dir__, "AgentMailer/lists/types/list_lists_response")
      autoload :ListCreateKind, ::File.join(__dir__, "AgentMailer/lists/types/list_create_kind")
      autoload :CreateListsResponse, ::File.join(__dir__, "AgentMailer/lists/types/create_lists_response")
      autoload :AddEntryListsResponse, ::File.join(__dir__, "AgentMailer/lists/types/add_entry_lists_response")
      autoload :RemoveEntryListsResponse, ::File.join(__dir__, "AgentMailer/lists/types/remove_entry_lists_response")
    end
  end

  module Suppressions
    module Types
      autoload :ListSuppressionsRequestReason, ::File.join(__dir__, "AgentMailer/suppressions/types/list_suppressions_request_reason")
      autoload :ListSuppressionsResponse, ::File.join(__dir__, "AgentMailer/suppressions/types/list_suppressions_response")
      autoload :CreateSuppressionRequestReason, ::File.join(__dir__, "AgentMailer/suppressions/types/create_suppression_request_reason")
      autoload :CreateSuppressionsResponse, ::File.join(__dir__, "AgentMailer/suppressions/types/create_suppressions_response")
    end
  end

  module Deliverability
    module Types
      autoload :SummaryDeliverabilityRequestRange, ::File.join(__dir__, "AgentMailer/deliverability/types/summary_deliverability_request_range")
    end
  end

  module Events
    module Types
      autoload :CreateTicketEventsResponse, ::File.join(__dir__, "AgentMailer/events/types/create_ticket_events_response")
    end
  end

  module Billing
    module Types
      autoload :GetBillingResponse, ::File.join(__dir__, "AgentMailer/billing/types/get_billing_response")
      autoload :BillingSelectionInterval, ::File.join(__dir__, "AgentMailer/billing/types/billing_selection_interval")
      autoload :CreateCheckoutBillingResponse, ::File.join(__dir__, "AgentMailer/billing/types/create_checkout_billing_response")
      autoload :CreatePortalBillingResponse, ::File.join(__dir__, "AgentMailer/billing/types/create_portal_billing_response")
    end
  end

  module A2A
    module Types
      autoload :SendTaskA2ARequestA2AVersion, ::File.join(__dir__, "AgentMailer/a2a/types/send_task_a2a_request_a2a_version")
      autoload :A2AJsonRpcRequestJsonrpc, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_json_rpc_request_jsonrpc")
      autoload :A2AJsonRpcRequestId, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_json_rpc_request_id")
      autoload :ListTasksA2ARequestDirection, ::File.join(__dir__, "AgentMailer/a2a/types/list_tasks_a2a_request_direction")
      autoload :ListTasksA2ARequestState, ::File.join(__dir__, "AgentMailer/a2a/types/list_tasks_a2a_request_state")
      autoload :ListTasksA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/list_tasks_a2a_response")
      autoload :GetTaskA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/get_task_a2a_response")
      autoload :A2ATaskUpdateState, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_task_update_state")
      autoload :A2ATaskUpdateMessageRole, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_task_update_message_role")
      autoload :A2ATaskUpdateMessagePartsItem, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_task_update_message_parts_item")
      autoload :A2ATaskUpdateMessage, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_task_update_message")
      autoload :A2ATaskUpdateArtifactsItemPartsItem, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_task_update_artifacts_item_parts_item")
      autoload :A2ATaskUpdateArtifactsItem, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_task_update_artifacts_item")
      autoload :UpdateTaskA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/update_task_a2a_response")
      autoload :SyncExternalTaskA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/sync_external_task_a2a_response")
      autoload :CancelTaskA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/cancel_task_a2a_response")
      autoload :ListPushConfigsA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/list_push_configs_a2a_response")
      autoload :CreateA2APushConfigRequestAuthenticationSchemesItem, ::File.join(__dir__, "AgentMailer/a2a/types/create_a2a_push_config_request_authentication_schemes_item")
      autoload :CreateA2APushConfigRequestAuthentication, ::File.join(__dir__, "AgentMailer/a2a/types/create_a2a_push_config_request_authentication")
      autoload :CreatePushConfigA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/create_push_config_a2a_response")
      autoload :GetPushConfigA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/get_push_config_a2a_response")
      autoload :SearchMessagesA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/search_messages_a2a_response")
      autoload :ListContextsA2ARequestDirection, ::File.join(__dir__, "AgentMailer/a2a/types/list_contexts_a2a_request_direction")
      autoload :ListContextsA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/list_contexts_a2a_response")
      autoload :GetContextA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/get_context_a2a_response")
      autoload :RenameContextA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/rename_context_a2a_response")
      autoload :SearchDirectoryA2ARequestScope, ::File.join(__dir__, "AgentMailer/a2a/types/search_directory_a2a_request_scope")
      autoload :SearchDirectoryA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/search_directory_a2a_response")
      autoload :A2AExternalCallMessageRole, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_external_call_message_role")
      autoload :A2AExternalCallMessagePartsItem, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_external_call_message_parts_item")
      autoload :A2AExternalCallMessage, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_external_call_message")
      autoload :CallExternalA2AResponse, ::File.join(__dir__, "AgentMailer/a2a/types/call_external_a2a_response")
      autoload :A2AAgentProfileSettingsSkillsItem, ::File.join(__dir__, "AgentMailer/a2a/types/a2a_agent_profile_settings_skills_item")
    end
  end

  module Contacts
    module Types
      autoload :ListContactsResponse, ::File.join(__dir__, "AgentMailer/contacts/types/list_contacts_response")
      autoload :ContactCreateChannelsItemKind, ::File.join(__dir__, "AgentMailer/contacts/types/contact_create_channels_item_kind")
      autoload :ContactCreateChannelsItem, ::File.join(__dir__, "AgentMailer/contacts/types/contact_create_channels_item")
      autoload :CreateContactsResponse, ::File.join(__dir__, "AgentMailer/contacts/types/create_contacts_response")
      autoload :LookupContactsResponse, ::File.join(__dir__, "AgentMailer/contacts/types/lookup_contacts_response")
      autoload :GetContactsResponse, ::File.join(__dir__, "AgentMailer/contacts/types/get_contacts_response")
      autoload :ContactAgentUpdateAddChannelsItemKind, ::File.join(__dir__, "AgentMailer/contacts/types/contact_agent_update_add_channels_item_kind")
      autoload :ContactAgentUpdateAddChannelsItem, ::File.join(__dir__, "AgentMailer/contacts/types/contact_agent_update_add_channels_item")
      autoload :UpdateContactsResponse, ::File.join(__dir__, "AgentMailer/contacts/types/update_contacts_response")
    end
  end

  module ConversationLinks
    module Types
      autoload :ListConversationLinksResponse, ::File.join(__dir__, "AgentMailer/conversation_links/types/list_conversation_links_response")
      autoload :CreateConversationLinksResponse, ::File.join(__dir__, "AgentMailer/conversation_links/types/create_conversation_links_response")
    end
  end
end
