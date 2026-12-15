# frozen_string_literal: true

module DFS
  module Orders
    class Client
      # @param client [DFS::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns a list of your orders by order ID.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :begin_
      # @option params [Integer, nil] :days
      # @option params [String, nil] :end_
      # @option params [Integer, nil] :limit
      # @option params [Integer, nil] :page
      # @option params [String, nil] :products
      # @option params [Boolean, nil] :rebill
      # @option params [Boolean, nil] :returns
      # @option params [DFS::Orders::Types::ListOrdersRequestScope, nil] :scope
      # @option params [DFS::Orders::Types::ListOrdersRequestStatus, nil] :status
      #
      # @example
      #   client.orders.list(
      #     begin_: "2025-01-01",
      #     end_: "2025-01-31",
      #     products: "furious-falcon"
      #   )
      #
      # @return [DFS::Types::GetAllOrders]
      def list(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["begin"] = params[:begin_] if params.key?(:begin_)
        query_params["days"] = params[:days] if params.key?(:days)
        query_params["end"] = params[:end_] if params.key?(:end_)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["page"] = params[:page] if params.key?(:page)
        query_params["products"] = params[:products] if params.key?(:products)
        query_params["rebill"] = params[:rebill] if params.key?(:rebill)
        query_params["returns"] = params[:returns] if params.key?(:returns)
        query_params["scope"] = params[:scope] if params.key?(:scope)
        query_params["status"] = params[:status] if params.key?(:status)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "orders",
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
          (response.body.to_s.empty? ? nil : DFS::Types::GetAllOrders.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates order tags and attributes.
      #
      # Active subscriptions with these attributes will automatically update to reflect the new tags and attributes.
      #
      # @param request_options [Hash]
      # @param params [DFS::Orders::Types::UpdateOrderTagsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.orders.update(orders: [{
      #     order: "abcDEFgHiJklM1N-3OP9q"
      #   }])
      #
      # @return [DFS::Types::UpdateOrderTagsResponse]
      def update(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "orders",
          body: DFS::Orders::Types::UpdateOrderTagsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::UpdateOrderTagsResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Retrieves the details of an order with the given `order_id`.
      #
      # If you specify multiple order IDs in the request, the response will return an array with each order object.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :order_id
      #
      # @example
      #   client.orders.retrieve(order_id: "abcDEFgHiJklM1N-3OP9q")
      #
      # @return [DFS::Types::GetOrdersByID]
      def retrieve(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "orders/#{URI.encode_uri_component(params[:order_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::GetOrdersByID.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
