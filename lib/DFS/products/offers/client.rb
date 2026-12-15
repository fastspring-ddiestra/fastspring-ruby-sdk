# frozen_string_literal: true

module DFS
  module Products
    module Offers
      class Client
        # @param client [DFS::Internal::Http::RawClient]
        #
        # @return [void]
        def initialize(client:)
          @client = client
        end

        # Retrieves product offers based on a specific `product_path` and offer type.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :product_path
        # @option params [DFS::Products::Offers::Types::RetrieveOffersRequestType, nil] :type
        #
        # @example
        #   client.products.offers.retrieve(product_path: "basic-laptop")
        #
        # @return [DFS::Types::GetAllOffersforProductByOfferTypeSuccessResponse]
        def retrieve(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params["type"] = params[:type] if params.key?(:type)

          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "products/offers/#{URI.encode_uri_component(params[:product_path].to_s)}",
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
            (response.body.to_s.empty? ? nil : DFS::Types::GetAllOffersforProductByOfferTypeSuccessResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Creates product offers or updates existing product offers.
        #
        # You can configure product offers to enhance the customer shopping experience by suggesting complementary or
        # alternative products.
        #
        # @param request_options [Hash]
        # @param params [DFS::Products::Offers::Types::CreateorupdateProductOffersRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :product_path
        #
        # @example
        #   client.products.offers.create_or_update(
        #     product_path: "premium-laptop",
        #     products: [{
        #       product: "premium-keyboard",
        #       offers: [{
        #         type: "cross-sell",
        #         display: {
        #           en: "Discover our complementary products to maximize your results."
        #         },
        #         items: %w[wireless-mouse keyboard-cover]
        #       }, {
        #         type: "addon",
        #         display: {
        #           en: "Enhance your experience with additional features."
        #         },
        #         items: ["extra-storage"]
        #       }, {
        #         type: "upsell",
        #         display: {
        #           en: "Upgrade to the premium version for more features."
        #         },
        #         items: ["premium-laptop"]
        #       }, {
        #         type: "downsell",
        #         display: {
        #           en: "Switch to a more affordable version of the product."
        #         },
        #         items: ["basic-laptop"]
        #       }]
        #     }]
        #   )
        #
        # @return [DFS::Types::ProductOffersResponses]
        def create_or_update(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request_data = DFS::Products::Offers::Types::CreateorupdateProductOffersRequest.new(params).to_h
          non_body_param_names = %w[product_path]
          body = request_data.except(*non_body_param_names)

          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "products/offers/#{URI.encode_uri_component(params[:product_path].to_s)}",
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
            (response.body.to_s.empty? ? nil : DFS::Types::ProductOffersResponses.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end
      end
    end
  end
end
