# frozen_string_literal: true

module DFS
  module Products
    class Client
      # @param client [DFS::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns a list of all product path IDs.
      #
      # @param request_options [Hash]
      # @param _params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.products.list
      #
      # @return [DFS::Types::GetAllProducts]
      def list(request_options: {}, **_params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "products",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::GetAllProducts.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates products or updates existing products.
      #
      # If you are creating products in bulk, you can add up to 300 at a time.
      #
      # @param request_options [Hash]
      # @param params [DFS::Products::Types::CreateoneormorenewproductsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.products.create_or_update(products: [{
      #     product: "new-laptop",
      #     display: {
      #       en: "New Laptop"
      #     },
      #     pricing: {
      #       price: {
      #         USD: 444.99,
      #         EUR: 899.99
      #       },
      #       trial: 14,
      #       interval: "month",
      #       intervalLength: 1,
      #       quantityBehavior: "allow",
      #       paymentCollected: true,
      #       paidTrial: false,
      #       quantityDiscounts: {
      #         "10" => 25
      #       },
      #       discountReason: {
      #         en: "Seasonal Promotion"
      #       },
      #       discountDuration: 1,
      #       reminderNotification: {
      #         enabled: true,
      #         interval: "day",
      #         intervalLength: 3
      #       },
      #       overdueNotification: {
      #         enabled: true,
      #         interval: "day",
      #         intervalLength: 3,
      #         amount: 10
      #       },
      #       cancellation: {
      #         interval: "month",
      #         intervalLength: 2
      #       }
      #     },
      #     badge: {
      #       en: "Best Value"
      #     },
      #     rank: 1,
      #     description: {
      #       summary: {
      #         en: "A lightweight, high-performance laptop."
      #       },
      #       action: {
      #         en: "Buy now to experience unparalleled portability."
      #       },
      #       full: {
      #         en: "The New Laptop is designed for students and professionals on the go."
      #       }
      #     },
      #     fulfillment: {
      #       instructions: {
      #         en: "Ships within 2-3 business days.",
      #         es: "Se envía en 2-3 días hábiles."
      #       }
      #     },
      #     image: "https://example.com/images/new-laptop.jpg",
      #     format: "digital",
      #     sku: "sku-98765",
      #     attributes: {
      #       color: "Silver",
      #       storage: "512GB SSD"
      #     }
      #   }])
      #
      # @return [DFS::Types::CreateOrUpdateProductsResponse]
      def create_or_update(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "products",
          body: DFS::Products::Types::CreateoneormorenewproductsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::CreateOrUpdateProductsResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Retrieves the details of an existing product with the given `product_path`.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :product_path
      #
      # @example
      #   client.products.retrieve(product_path: "premium-laptop")
      #
      # @return [DFS::Types::GetProductsByPth]
      def retrieve(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "products/#{URI.encode_uri_component(params[:product_path].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::GetProductsByPth.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes a product with the given `product_path`.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :product_path
      #
      # @example
      #   client.products.delete(product_path: "premium-laptop")
      #
      # @return [DFS::Types::DeleteProductSuccessResponse]
      def delete(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "products/#{URI.encode_uri_component(params[:product_path].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::DeleteProductSuccessResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Preview estimated indirect taxes (VAT, GST, sales tax) for products before checkout.
      #
      # Returns per-item details:
      # - `jurisdiction`, `taxType`, `taxRate`, `taxPercent`, `taxPrice`, and localized display amounts.
      #
      # Send requests as one or more country/currency groups:
      # - U.S. groups: include `zip` at the **group level** to compute sales tax. If omitted, the response may return
      # `taxRate: 0` and `taxPrice: 0`. ZIP is only supported at the group level.
      # - Pricing:
      #
      #   - Virtual/non-catalog items: `pricing.price` is required.
      #   - Catalog items: if `pricing.price` (or `price`) is provided, it overrides the catalog price for the preview.
      #
      # @param request_options [Hash]
      # @param params [DFS::Products::Types::TaxRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.products.preview_tax(groups: [{
      #     country: "US",
      #     currency: "USD",
      #     zip: "35006",
      #     items: [{
      #       product: "virtual-coaching",
      #       pricing: {
      #         price: 299
      #       }
      #     }]
      #   }])
      #
      # @return [DFS::Types::TaxResponse]
      def preview_tax(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "products/tax",
          body: DFS::Products::Types::TaxRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::TaxResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # @return [DFS::Offers::Client]
      def offers
        @offers ||= DFS::Products::Offers::Client.new(client: @client)
      end

      # @return [DFS::Price::Client]
      def price
        @price ||= DFS::Products::Price::Client.new(client: @client)
      end
    end
  end
end
