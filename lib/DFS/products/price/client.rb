# frozen_string_literal: true

module DFS
  module Products
    module Price
      class Client
        # @param client [DFS::Internal::Http::RawClient]
        #
        # @return [void]
        def initialize(client:)
          @client = client
        end

        # Returns all prices for all products, including product discount details.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String, nil] :country
        # @option params [String, nil] :currency
        # @option params [Integer, nil] :limit
        # @option params [Integer, nil] :page
        #
        # @example
        #   client.products.price.list(
        #     country: "US",
        #     currency: "USD"
        #   )
        #
        # @return [DFS::Types::GetAllProductPriceSuccessResponse]
        def list(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params["country"] = params[:country] if params.key?(:country)
          query_params["currency"] = params[:currency] if params.key?(:currency)
          query_params["limit"] = params[:limit] if params.key?(:limit)
          query_params["page"] = params[:page] if params.key?(:page)

          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "products/price",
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
            (response.body.to_s.empty? ? nil : DFS::Types::GetAllProductPriceSuccessResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Retrieves prices for a specific product with the given `product_path`, including product discount details.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :product_path
        # @option params [String, nil] :country
        # @option params [String, nil] :currency
        #
        # @example
        #   client.products.price.retrieve(
        #     product_path: "basic-laptop",
        #     country: "US",
        #     currency: "USD"
        #   )
        #
        # @return [DFS::Types::GetProductPriceSuccessResponse]
        def retrieve(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params["country"] = params[:country] if params.key?(:country)
          query_params["currency"] = params[:currency] if params.key?(:currency)

          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "products/price/#{URI.encode_uri_component(params[:product_path].to_s)}",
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
            (response.body.to_s.empty? ? nil : DFS::Types::GetProductPriceSuccessResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end
      end
    end
  end
end
