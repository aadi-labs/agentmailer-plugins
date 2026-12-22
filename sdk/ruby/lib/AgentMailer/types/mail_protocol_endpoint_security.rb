# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module MailProtocolEndpointSecurity
      extend AgentMailer::Internal::Types::Enum

      TLS = "tls"
      STARTTLS = "starttls"
    end
  end
end
