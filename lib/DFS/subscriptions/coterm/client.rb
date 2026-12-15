# frozen_string_literal: true

module DFS
  module Subscriptions
    module Coterm
      class Client
        # @param client [DFS::Internal::Http::RawClient]
        #
        # @return [void]
        def initialize(client:)
          @client = client
        end

        # Creates a new co-term group for eligible subscriptions under the same account.
        #
        # @param request_options [Hash]
        # @param params [DFS::Subscriptions::Coterm::Types::CreateCoTermGroupRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        #
        # @example
        #   client.subscriptions.coterm.create(
        #     account_id: "Mn7Op8Qr9St0Uv1Wx2Yz3A",
        #     co_term_group: {}
        #   )
        #
        # @return [DFS::Types::CoTermCreateResponse]
        def create(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "subscriptions/coterm",
            body: DFS::Subscriptions::Coterm::Types::CreateCoTermGroupRequest.new(params).to_h,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise DFS::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : DFS::Types::CoTermCreateResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Retrieves details for a specific co-term group using its ID.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :coterm_group_id
        #
        # @example
        #   client.subscriptions.coterm.retrieve(coterm_group_id: "X_yZ1a2Bc3De4Fg5Hi6JkL")
        #
        # @return [DFS::Types::CoTermDetailResponse]
        def retrieve(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "subscriptions/coterm/#{URI.encode_uri_component(params[:coterm_group_id].to_s)}",
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise DFS::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : DFS::Types::CoTermDetailResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Add or remove subscriptions from an existing co-term group.
        #
        # Use the `action` parameter to specify "ADD" or "REMOVE".
        #
        # @param request_options [Hash]
        # @param params [DFS::Subscriptions::Coterm::Types::UpdateCoTermGroupRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :coterm_group_id
        #
        # @example
        #   client.subscriptions.coterm.update(
        #     coterm_group_id: "X_yZ1a2Bc3De4Fg5Hi6JkL",
        #     action: "ADD",
        #     subscriptions: ["Fg2Hi3Jk4Lm5No6Pq7Rs8T"]
        #   )
        #
        # @return [DFS::Types::CoTermUpdateResponse]
        def update(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request_data = DFS::Subscriptions::Coterm::Types::UpdateCoTermGroupRequest.new(params).to_h
          non_body_param_names = %w[cotermGroupId]
          body = request_data.except(*non_body_param_names)

          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "subscriptions/coterm/#{URI.encode_uri_component(params[:coterm_group_id].to_s)}",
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
            (response.body.to_s.empty? ? nil : DFS::Types::CoTermUpdateResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Dissolves the co-term group.
        #
        # Subscriptions are ungrouped and their status is set to "Opted Out". This does not cancel the subscriptions,
        # only the grouping.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :coterm_group_id
        #
        # @example
        #   client.subscriptions.coterm.delete(coterm_group_id: "X_yZ1a2Bc3De4Fg5Hi6JkL")
        #
        # @return [DFS::Types::CoTermDeleteResponse]
        def delete(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "DELETE",
            path: "subscriptions/coterm/#{URI.encode_uri_component(params[:coterm_group_id].to_s)}",
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise DFS::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : DFS::Types::CoTermDeleteResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Calculates proration, tax, and next charge amounts for a co-term group without executing the changes.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :coterm_group_id
        #
        # @example
        #   client.subscriptions.coterm.estimate(coterm_group_id: "X_yZ1a2Bc3De4Fg5Hi6JkL")
        #
        # @return [DFS::Types::CoTermEstimateResponse]
        def estimate(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "subscriptions/coterm/#{URI.encode_uri_component(params[:coterm_group_id].to_s)}/estimate",
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise DFS::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : DFS::Types::CoTermEstimateResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Finalizes the co-term group and applies billing changes.
        #
        # This operation generates an Order ID and returns the new aligned billing period dates for the group.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :coterm_group_id
        #
        # @example
        #   client.subscriptions.coterm.execute(coterm_group_id: "X_yZ1a2Bc3De4Fg5Hi6JkL")
        #
        # @return [DFS::Types::CoTermExecutionResponse]
        def execute(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "subscriptions/coterm/#{URI.encode_uri_component(params[:coterm_group_id].to_s)}/execute",
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise DFS::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : DFS::Types::CoTermExecutionResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end
      end
    end
  end
end
