# frozen_string_literal: true

module DFS
  module Coupons
    class Client
      # @param client [DFS::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns an array of all coupon path identifiers.
      #
      # **Note:** Returns path identifiers only — not full coupon objects.
      # Use `GET /coupons/{coupon_id}` to retrieve full details for a specific
      # coupon. Expansion is not supported on this endpoint.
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
      #   client.coupons.list
      #
      # @return [DFS::Coupons::Types::ListCouponsResponse]
      def list(request_options: {}, **_params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "coupons",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Coupons::Types::ListCouponsResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a new coupon or updates an existing one. The operation is
      # determined automatically based on whether the `coupon` path identifier
      # already exists — no separate update endpoint is required.
      #
      # The `action` field in the response confirms which operation was
      # performed: `coupon.create` or `coupon.update`.
      #
      # **Warning:** Including the `codes` array in an update request
      # permanently replaces all existing codes. Omit the `codes` field to
      # preserve existing codes.
      #
      # @param request_options [Hash]
      # @param params [DFS::Coupons::Types::CouponRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.coupons.create(
      #     coupon: "summer-sale-2026",
      #     order_level_discount: true,
      #     discount: {
      #       type: "flat",
      #       amount: {
      #         USD: 10,
      #         EUR: 9,
      #         GBP: 8
      #       }
      #     },
      #     reason: {
      #       en: "Summer Sale — $10 off your order"
      #     },
      #     limit: 500,
      #     available: {
      #       start: "2026-06-01",
      #       end: "2026-08-31"
      #     },
      #     codes: ["SUMMER10"]
      #   )
      #
      # @return [DFS::Coupons::Types::CreateCouponsResponse]
      def create(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "coupons",
          body: DFS::Coupons::Types::CouponRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Coupons::Types::CreateCouponsResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns full details for a specific coupon by its path identifier.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :coupon_id
      # @option params [Boolean, nil] :expand
      #
      # @example
      #   client.coupons.retrieve(coupon_id: "summer-sale-2026")
      #
      # @return [DFS::Types::CouponResponse]
      def retrieve(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["expand"] = params[:expand] if params.key?(:expand)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "coupons/#{URI.encode_uri_component(params[:coupon_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : DFS::Types::CouponResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Adds new codes to an existing coupon. This operation is additive —
      # existing codes are preserved and the new codes are appended.
      #
      # **Code handling**
      #
      # - **Case:** Codes are normalized to uppercase on storage. `summer10`
      #   and `SUMMER10` are treated as the same code.
      # - **Duplicates:** Duplicate codes within a single request are
      #   accepted without error and echoed verbatim in the response, but
      #   storage silently dedupes to a single entry per unique
      #   (case-insensitive) code. Call
      #   `GET /coupons/{coupon_id}/codes` after a write to confirm the
      #   stored state.
      # - **Format:** Codes must contain only alphanumeric characters,
      #   hyphens, and underscores. Spaces and other special characters
      #   are rejected.
      #
      # @param request_options [Hash]
      # @param params [DFS::Coupons::Types::AddCodesRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :coupon_id
      #
      # @example
      #   client.coupons.create_codes(
      #     coupon_id: "summer-sale-2026",
      #     codes: %w[SUMMER10 SUMMER20 SUMMER30]
      #   )
      #
      # @return [DFS::Types::AddCodesSuccessResponse]
      def create_codes(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request_data = DFS::Coupons::Types::AddCodesRequest.new(params).to_h
        non_body_param_names = %w[coupon_id]
        body = request_data.except(*non_body_param_names)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "coupons/#{URI.encode_uri_component(params[:coupon_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : DFS::Types::AddCodesSuccessResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Permanently deletes a coupon by its path identifier.
      #
      # **Warning:** A coupon cannot be deleted while it has active codes.
      # Remove all codes first using `DELETE /coupons/{coupon_id}/codes`,
      # then delete the coupon.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :coupon_id
      #
      # @example
      #   client.coupons.delete(coupon_id: "summer-sale-2026")
      #
      # @return [DFS::Types::DeleteCouponSuccessResponse]
      def delete(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "coupons/#{URI.encode_uri_component(params[:coupon_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::DeleteCouponSuccessResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # @return [DFS::Codes::Client]
      def codes
        @codes ||= DFS::Coupons::Codes::Client.new(client: @client)
      end
    end
  end
end
