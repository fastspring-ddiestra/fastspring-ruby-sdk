# frozen_string_literal: true

module DFS
  module Events
    class Client
      # @param client [DFS::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns a list of processed events within a specific time range.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer, nil] :days
      # @option params [String, nil] :begin_
      # @option params [String, nil] :end_
      # @option params [String, nil] :webhook
      #
      # @example
      #   client.events.list_processed(
      #     begin_: "2025-01-01",
      #     end_: "2025-01-31"
      #   )
      #
      # @return [DFS::Types::GetEventsResponse]
      def list_processed(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["days"] = params[:days] if params.key?(:days)
        query_params["begin"] = params[:begin_] if params.key?(:begin_)
        query_params["end"] = params[:end_] if params.key?(:end_)
        query_params["webhook"] = params[:webhook] if params.key?(:webhook)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "events/processed",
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
          (response.body.to_s.empty? ? nil : DFS::Types::GetEventsResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns a list of unprocessed events within a specific time range.
      #
      # After you retrieve a missed event, you can mark it as processed by posting to the `/events` endpoint.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer, nil] :days
      # @option params [String, nil] :begin_
      # @option params [String, nil] :end_
      # @option params [String, nil] :webhook
      #
      # @example
      #   client.events.list_unprocessed(
      #     begin_: "2025-01-01",
      #     end_: "2025-01-31"
      #   )
      #
      # @return [DFS::Types::GetEventsResponseUnprocessed]
      def list_unprocessed(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["days"] = params[:days] if params.key?(:days)
        query_params["begin"] = params[:begin_] if params.key?(:begin_)
        query_params["end"] = params[:end_] if params.key?(:end_)
        query_params["webhook"] = params[:webhook] if params.key?(:webhook)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "events/unprocessed",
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
          (response.body.to_s.empty? ? nil : DFS::Types::GetEventsResponseUnprocessed.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Marks an event with the given `event_id` as either **processed** or **unprocessed**.
      #
      # @param request_options [Hash]
      # @param params [DFS::Events::Types::UpdateasingleeventRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :event_id
      #
      # @example
      #   client.events.update(
      #     event_id: "ABCDEFGHIJK1LMNOPQR2STUV3WXYZAB",
      #     processed: true
      #   )
      #
      # @return [DFS::Types::EventsUpdateResponse]
      def update(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request_data = DFS::Events::Types::UpdateasingleeventRequest.new(params).to_h
        non_body_param_names = %w[event_id]
        body = request_data.except(*non_body_param_names)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "events/#{URI.encode_uri_component(params[:event_id].to_s)}",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::EventsUpdateResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
