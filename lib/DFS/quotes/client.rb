# frozen_string_literal: true

module DFS
  module Quotes
    class Client
      # @param client [DFS::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns a list of your quotes.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :created_email
      # @option params [Boolean, nil] :only_quote_id
      # @option params [DFS::Quotes::Types::ListQuotesRequestStatusesItem, nil] :statuses
      #
      # @example
      #   client.quotes.list(
      #     created_email: "jane.doe@example.com",
      #     only_quote_id: true
      #   )
      #
      # @return [DFS::Types::ListAllQuotesResponse]
      def list(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["createdEmail"] = params[:created_email] if params.key?(:created_email)
        query_params["onlyQuoteId"] = params[:only_quote_id] if params.key?(:only_quote_id)
        query_params["statuses"] = params[:statuses] if params.key?(:statuses)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "quotes",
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
          (response.body.to_s.empty? ? nil : DFS::Types::ListAllQuotesResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            403 => DFS::Types::AuthFailureResponse
          }
          error_body = DFS::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Creates a new quote with an open status.
      #
      # @param request_options [Hash]
      # @param params [DFS::Quotes::Types::CreateQuoteRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.quotes.create(
      #     items: [{
      #       product: "add-on-subscription"
      #     }],
      #     name: "Name of the quote",
      #     recipient: {
      #       email: "jane.doe@example.com",
      #       first: "Jane",
      #       last: "Doe"
      #     },
      #     recipient_address: {
      #       country: "US",
      #       postalCode: "12345"
      #     }
      #   )
      #
      # @return [DFS::Types::Quote]
      def create(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "quotes",
          body: DFS::Quotes::Types::CreateQuoteRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::Quote.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            403 => DFS::Types::AuthFailureResponse
          }
          error_body = DFS::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Retrieves the details of an existing quote with the given `quote_id`.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :quote_id
      #
      # @example
      #   client.quotes.retrieve(quote_id: "AB1CD23EFG45H6IJKLMNOPQ78R9S")
      #
      # @return [DFS::Types::Quote]
      def retrieve(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "quotes/#{URI.encode_uri_component(params[:quote_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::Quote.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            403 => DFS::Types::AuthFailureResponse
          }
          error_body = DFS::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Updates an existing quote with the given `quote_id` by setting the values of the request body passed. Any
      # properties not provided will be left unchanged.
      #
      # @param request_options [Hash]
      # @param params [DFS::Quotes::Types::UpdateQuoteRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :quote_id
      #
      # @example
      #   client.quotes.update(
      #     quote_id: "AB1CD23EFG45H6IJKLMNOPQ78R9S",
      #     currency: "USD",
      #     expiration_date_days: 30,
      #     fulfillment_term: "ON_PAYMENT",
      #     items: [{
      #       product: "add-on-subscription"
      #     }],
      #     name: "Name of the quote",
      #     recipient: {
      #       email: "jane.doe@example.com",
      #       first: "Jane",
      #       last: "Doe"
      #     },
      #     recipient_address: {
      #       country: "US",
      #       postalCode: "12345"
      #     }
      #   )
      #
      # @return [DFS::Types::Quote]
      def update(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request_data = DFS::Quotes::Types::UpdateQuoteRequest.new(params).to_h
        non_body_param_names = %w[quote_id]
        body = request_data.except(*non_body_param_names)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PUT",
          path: "quotes/#{URI.encode_uri_component(params[:quote_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : DFS::Types::Quote.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            403 => DFS::Types::AuthFailureResponse
          }
          error_body = DFS::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Cancels a quote with the given `quote_id` and sets the status to `CANCELED`. Once canceled, the quote link is no
      # longer available.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :quote_id
      #
      # @example
      #   client.quotes.cancel(quote_id: "AB1CD23EFG45H6IJKLMNOPQ78R9S")
      #
      # @return [DFS::Types::Quote]
      def cancel(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "quotes/#{URI.encode_uri_component(params[:quote_id].to_s)}/cancel",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::Quote.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            403 => DFS::Types::AuthFailureResponse
          }
          error_body = DFS::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end
    end
  end
end
