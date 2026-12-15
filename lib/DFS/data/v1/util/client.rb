# frozen_string_literal: true

module DFS
  module Data
    module V1
      module Util
        class Client
          # @param client [DFS::Internal::Http::RawClient]
          #
          # @return [void]
          def initialize(client:)
            @client = client
          end

          # Resets the cache for data service endpoints.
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
          #   client.data.v1.util.reset_cache
          #
          # @return [String]
          def reset_cache(request_options: {}, **_params)
            request = DFS::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: "GET",
              path: "data/v1/util/cache",
              request_options: request_options
            )
            begin
              response = @client.send(request)
            rescue Net::HTTPRequestTimeout
              raise DFS::Errors::TimeoutError
            end
            code = response.code.to_i
            return response.body if code.between?(200, 299)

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
end
