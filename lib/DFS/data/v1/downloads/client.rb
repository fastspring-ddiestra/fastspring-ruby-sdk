# frozen_string_literal: true

module DFS
  module Data
    module V1
      module Downloads
        class Client
          # @param client [DFS::Internal::Http::RawClient]
          #
          # @return [void]
          def initialize(client:)
            @client = client
          end

          # Downloads a report with the given `job_id`.
          #
          # @param request_options [Hash]
          # @param params [Hash]
          # @option request_options [String] :base_url
          # @option request_options [Hash{String => Object}] :additional_headers
          # @option request_options [Hash{String => Object}] :additional_query_parameters
          # @option request_options [Hash{String => Object}] :additional_body_parameters
          # @option request_options [Integer] :timeout_in_seconds
          # @option params [String] :job_id
          #
          # @example
          #   client.data.v1.downloads.retrieve(job_id: "job_id")
          #
          # @return [String]
          def retrieve(request_options: {}, **params)
            params = DFS::Internal::Types::Utils.normalize_keys(params)
            request = DFS::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: "GET",
              path: "data/v1/downloads/#{URI.encode_uri_component(params[:job_id].to_s)}",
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
