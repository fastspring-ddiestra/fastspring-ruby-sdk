# frozen_string_literal: true

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        class Client
          # @param client [DFS::Internal::Http::RawClient]
          #
          # @return [void]
          def initialize(client:)
            @client = client
          end

          # Creates or updates a cancel survey for a subscription.
          #
          # Either `reasonId` or `reasonName` can be provided, but `reasonId` takes precedence.
          #
          # @param request_options [Hash]
          # @param params [DFS::Subscriptions::CancelSurvey::Response::Types::CreateResponseRequest]
          # @option request_options [String] :base_url
          # @option request_options [Hash{String => Object}] :additional_headers
          # @option request_options [Hash{String => Object}] :additional_query_parameters
          # @option request_options [Hash{String => Object}] :additional_body_parameters
          # @option request_options [Integer] :timeout_in_seconds
          #
          # @example
          #   client.subscriptions.cancel_survey.response.create(
          #     subscription: "aBCDE12fGH3iJkL4mNOpqr",
          #     cancel_survey: {
          #       reasonId: "1"
          #     }
          #   )
          #
          # @return [DFS::Subscriptions::CancelSurvey::Response::Types::CreateResponseResponse]
          def create(request_options: {}, **params)
            params = DFS::Internal::Types::Utils.normalize_keys(params)
            request = DFS::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: "POST",
              path: "subscriptions/cancelSurvey/response",
              body: DFS::Subscriptions::CancelSurvey::Response::Types::CreateResponseRequest.new(params).to_h,
              request_options: request_options
            )
            begin
              response = @client.send(request)
            rescue Net::HTTPRequestTimeout
              raise DFS::Errors::TimeoutError
            end
            code = response.code.to_i
            if code.between?(200, 299)
              (response.body.to_s.empty? ? nil : DFS::Subscriptions::CancelSurvey::Response::Types::CreateResponseResponse.load(response.body))
            else
              error_class = DFS::Errors::ResponseError.subclass_for_code(code)
              raise error_class.new(response.body, code: code, headers: response.to_hash)
            end
          end

          # Returns a paginated list of cancel survey responses submitted within a specific date range.
          #
          # Results can be filtered by `startDate`, `endDate`, and optionally by `productPath`.
          #
          # Supports sorting by `creationTime` or `reasonId`, in ascending or descending order.
          #
          # @param request_options [Hash]
          # @param params [DFS::Subscriptions::CancelSurvey::Response::Types::QueryResponseRequest]
          # @option request_options [String] :base_url
          # @option request_options [Hash{String => Object}] :additional_headers
          # @option request_options [Hash{String => Object}] :additional_query_parameters
          # @option request_options [Hash{String => Object}] :additional_body_parameters
          # @option request_options [Integer] :timeout_in_seconds
          #
          # @example
          #   client.subscriptions.cancel_survey.response.query(
          #     start_date: "2025-01-01T00:00:00Z",
          #     end_date: "2026-01-31T23:59:59Z",
          #     pagination: {
          #       limit: 30,
          #       offset: 0
          #     }
          #   )
          #
          # @return [DFS::Subscriptions::CancelSurvey::Response::Types::QueryResponseResponse]
          def query(request_options: {}, **params)
            params = DFS::Internal::Types::Utils.normalize_keys(params)
            request = DFS::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: "POST",
              path: "subscriptions/cancelSurvey/response/query",
              body: DFS::Subscriptions::CancelSurvey::Response::Types::QueryResponseRequest.new(params).to_h,
              request_options: request_options
            )
            begin
              response = @client.send(request)
            rescue Net::HTTPRequestTimeout
              raise DFS::Errors::TimeoutError
            end
            code = response.code.to_i
            if code.between?(200, 299)
              (response.body.to_s.empty? ? nil : DFS::Subscriptions::CancelSurvey::Response::Types::QueryResponseResponse.load(response.body))
            else
              error_class = DFS::Errors::ResponseError.subclass_for_code(code)
              raise error_class.new(response.body, code: code, headers: response.to_hash)
            end
          end
        end
      end
    end
  end
end
