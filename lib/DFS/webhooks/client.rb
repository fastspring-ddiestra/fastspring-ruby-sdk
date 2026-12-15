# frozen_string_literal: true

module DFS
  module Webhooks
    class Client
      # @param client [DFS::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Updates the HMAC secret for a webhook endpoint.
      #
      #
      # The HMAC secret is a key used to create an encrypted hash of the webhook payload, ensuring the integrity and
      # authenticity of messages sent to your webhook URL.
      #
      #
      # Ensure your server can decrypt messages with the new HMAC key before
      # updating. Discard the old HMAC secret after the update is completed.
      #
      #
      # Visit our [Message Security](https://developer.fastspring.com/reference/message-security) section for more
      # details on how to use this HMAC secret.
      #
      # @param request_options [Hash]
      # @param params [DFS::Webhooks::Types::UpdateKeySecretWebhooksRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.webhooks.update_key_secret(
      #     url: "https://example.com/webhook-endpoint",
      #     hmac_secret: "newHmacSecret123456789"
      #   )
      #
      # @return [DFS::Webhooks::Types::UpdateKeySecretWebhooksResponse]
      def update_key_secret(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "webhooks/keys",
          body: DFS::Webhooks::Types::UpdateKeySecretWebhooksRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Webhooks::Types::UpdateKeySecretWebhooksResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
