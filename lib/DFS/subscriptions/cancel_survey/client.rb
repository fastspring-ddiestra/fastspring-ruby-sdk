# frozen_string_literal: true

module DFS
  module Subscriptions
    module CancelSurvey
      class Client
        # @param client [DFS::Internal::Http::RawClient]
        #
        # @return [void]
        def initialize(client:)
          @client = client
        end

        # Retrieves the cancel survey state for a specific `subscriptionId`.
        # - If the subscription is **active**, returns the full list of cancel reasons for display.
        #
        # - If the subscription is **already canceled**, returns the selected reason, feedback, and language used during
        # cancellation.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :subscription_id
        # @option params [DFS::Subscriptions::CancelSurvey::Types::RetrieveCancelSurveyRequestLang, nil] :lang
        #
        # @example
        #   client.subscriptions.cancel_survey.retrieve(subscription_id: "1abc2DE_FGhIjKLm3NoPQR")
        #
        # @return [DFS::Types::CancelSurveyResponse]
        def retrieve(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params["lang"] = params[:lang] if params.key?(:lang)

          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "subscriptions/cancelSurvey/reasons/#{URI.encode_uri_component(params[:subscription_id].to_s)}",
            query: query_params,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise DFS::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : DFS::Types::CancelSurveyResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # @return [DFS::Response::Client]
        def response
          @response ||= DFS::Subscriptions::CancelSurvey::Response::Client.new(client: @client)
        end
      end
    end
  end
end
