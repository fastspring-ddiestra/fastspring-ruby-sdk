# frozen_string_literal: true

module DFS
  module Data
    module V1
      module Jobs
        class Client
          # @param client [DFS::Internal::Http::RawClient]
          #
          # @return [void]
          def initialize(client:)
            @client = client
          end

          # Returns a list of all jobs and their status.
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
          #   client.data.v1.jobs.list
          #
          # @return [Array[DFS::Types::GetJobsResponseItem]]
          def list(request_options: {}, **_params)
            request = DFS::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: "GET",
              path: "data/v1/jobs",
              request_options: request_options
            )
            begin
              response = @client.send(request)
            rescue Net::HTTPRequestTimeout
              raise DFS::Errors::TimeoutError
            end
            code = response.code.to_i
            if code.between?(200, 299)
              (response.body.to_s.empty? ? nil : DFS::Types::GetJobsResponse.load(response.body))
            else
              error_class = DFS::Errors::ResponseError.subclass_for_code(code)
              error_types = {
                403 => DFS::Types::AuthFailureResponse
              }
              error_body = DFS::Errors::ResponseError.load_error_body(code, response.body, error_types)
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Returns the details of an existing job with the given `job_id`.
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
          #   client.data.v1.jobs.retrieve(job_id: "JOBABCDEFGHIJKLMNOPQRS1TUVWX")
          #
          # @return [DFS::Types::GetJobIDResponse]
          def retrieve(request_options: {}, **params)
            params = DFS::Internal::Types::Utils.normalize_keys(params)
            request = DFS::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: "GET",
              path: "data/v1/jobs/#{URI.encode_uri_component(params[:job_id].to_s)}",
              request_options: request_options
            )
            begin
              response = @client.send(request)
            rescue Net::HTTPRequestTimeout
              raise DFS::Errors::TimeoutError
            end
            code = response.code.to_i
            if code.between?(200, 299)
              (response.body.to_s.empty? ? nil : DFS::Types::GetJobIDResponse.load(response.body))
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
  end
end
