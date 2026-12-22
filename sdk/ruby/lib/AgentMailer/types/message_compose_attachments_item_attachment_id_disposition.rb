# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module MessageComposeAttachmentsItemAttachmentIDDisposition
      extend AgentMailer::Internal::Types::Enum

      ATTACHMENT = "attachment"
      INLINE = "inline"
    end
  end
end
