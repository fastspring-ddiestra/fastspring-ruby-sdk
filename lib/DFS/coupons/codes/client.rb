# frozen_string_literal: true

module DFS
  module Coupons
    module Codes
      class Client
        # @param client [DFS::Internal::Http::RawClient]
        #
        # @return [void]
        def initialize(client:)
          @client = client
        end

        # Returns all codes associated with a coupon.
        #
        # **Note:** Use this endpoint to retrieve the full list of codes for
        # coupons with more than 1,000 codes. The `GET /coupons/{coupon_id}`
        # endpoint returns a maximum of 1,000 codes.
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
        #   client.coupons.codes.list(coupon_id: "summer-sale-2026")
        #
        # @return [DFS::Types::CouponCodesResponse]
        def list(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "coupons/#{URI.encode_uri_component(params[:coupon_id].to_s)}/codes",
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise DFS::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : DFS::Types::CouponCodesResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Permanently deletes all codes for a coupon.
        #
        # **Warning:** After this operation, the coupon will have no active
        # codes and cannot be applied at checkout until new codes are added
        # via `POST /coupons/{coupon_id}`.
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
        #   client.coupons.codes.delete(coupon_id: "summer-sale-2026")
        #
        # @return [DFS::Types::DeleteCodesSuccessResponse]
        def delete(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "DELETE",
            path: "coupons/#{URI.encode_uri_component(params[:coupon_id].to_s)}/codes",
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise DFS::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : DFS::Types::DeleteCodesSuccessResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end
      end
    end
  end
end
