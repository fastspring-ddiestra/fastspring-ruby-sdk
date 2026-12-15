# frozen_string_literal: true

module DFS
  module Returns
    class Client
      # @param client [DFS::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Creates an order return request for full, partial, or combined refunds and returns processing details for each
      # requested return.
      #
      # Use the **Examples** dropdown in the **Try It!** panel to select a request body:
      #
      #
      # | Example           | Description
      # |
      # |-------------------|-----------------------------------------------------------------------------------------------------|
      # | **Full return**   | Submits a full refund for the specified order, returning 100% of its value without
      # item‑level details. |
      # | **Partial return**| Issues a partial refund for the specified order, refunding only the listed items and
      # amounts.       |
      # | **Combined return**| Mixes modes: one order is fully refunded, while another gets a partial refund on
      # specified items.  |
      #
      # @param request_options [Hash]
      # @param params [DFS::Returns::Types::PostReturnsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.returns.create(returns: [{
      #     order: "abCdE1FGH2Hij3KLMnOpqR",
      #     reason: "DUPLICATE_ORDER",
      #     note: "As requested by customer",
      #     notification: "ORIGINAL",
      #     refundType: "FULL"
      #   }])
      #
      # @return [DFS::Types::PostReturnsResponse]
      def create(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "returns",
          body: DFS::Returns::Types::PostReturnsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::PostReturnsResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Retrieves the details of one or more returns.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :return_id
      #
      # @example
      #   client.returns.retrieve(return_id: "aBCDE12fGH3iJkL4mNOpqr")
      #
      # @return [DFS::Types::GetReturnsResponse]
      def retrieve(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "returns/#{URI.encode_uri_component(params[:return_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::GetReturnsResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
