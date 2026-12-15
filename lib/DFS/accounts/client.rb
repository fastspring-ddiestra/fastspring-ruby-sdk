# frozen_string_literal: true

module DFS
  module Accounts
    class Client
      # @param client [DFS::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns a list of your accounts.
      #
      # If no parameters are sent, the operation will return an array of account IDs.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :email
      # @option params [String, nil] :custom
      # @option params [String, nil] :global
      # @option params [String, nil] :order_id
      # @option params [String, nil] :order_reference
      # @option params [String, nil] :subscription_id
      # @option params [String, nil] :products
      # @option params [DFS::Accounts::Types::ListAccountsRequestSubscriptions, nil] :subscriptions
      # @option params [String, nil] :refunds
      # @option params [Float, nil] :limit
      # @option params [Float, nil] :page
      #
      # @example
      #   client.accounts.list(
      #     email: "first.last@domain.com",
      #     custom: "customKey",
      #     global: "ab-Cd9e8F6ghiJ-Okl3M3n",
      #     order_id: "aAB0cdefGHiJkL0m8n8OpQ",
      #     order_reference: "ABC230906-7581-30108",
      #     subscription_id: "84a1bCDEf86g_-HijK_LMN",
      #     products: "product-testing",
      #     refunds: "true",
      #     limit: 50,
      #     page: 1
      #   )
      #
      # @return [DFS::Types::GetAllAccounts]
      def list(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["email"] = params[:email] if params.key?(:email)
        query_params["custom"] = params[:custom] if params.key?(:custom)
        query_params["global"] = params[:global] if params.key?(:global)
        query_params["orderId"] = params[:order_id] if params.key?(:order_id)
        query_params["orderReference"] = params[:order_reference] if params.key?(:order_reference)
        query_params["subscriptionId"] = params[:subscription_id] if params.key?(:subscription_id)
        query_params["products"] = params[:products] if params.key?(:products)
        query_params["subscriptions"] = params[:subscriptions] if params.key?(:subscriptions)
        query_params["refunds"] = params[:refunds] if params.key?(:refunds)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["page"] = params[:page] if params.key?(:page)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "accounts",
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
          (response.body.to_s.empty? ? nil : DFS::Types::GetAllAccounts.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a new account object.
      #
      # When you create an account, we recommend to include the customer's country. Some transactions may fail if you do
      # not include it, as this field is required for specific payment methods.
      #
      # @param request_options [Hash]
      # @param params [DFS::Accounts::Types::CreateOneAccountRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.accounts.create(contact: {
      #     first: "First",
      #     last: "Last",
      #     email: "first.last@domain.com"
      #   })
      #
      # @return [DFS::Types::CreateOneAccountResponse]
      def create(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "accounts",
          body: DFS::Accounts::Types::CreateOneAccountRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::CreateOneAccountResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns the details of an account with the given `account_id`.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :account_id
      #
      # @example
      #   client.accounts.retrieve(account_id: "abcDEFgHiJklM1N-3OP9q")
      #
      # @return [DFS::Types::GetOneAccount]
      def retrieve(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "accounts/#{URI.encode_uri_component(params[:account_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::GetOneAccount.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates an account by setting the values of the parameters passed. Any parameters not provided are left
      # unchanged.
      #
      # @param request_options [Hash]
      # @param params [DFS::Accounts::Types::UpdateOneAccountRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :account_id
      #
      # @example
      #   client.accounts.update(account_id: "account_id")
      #
      # @return [DFS::Types::UpdateOneAccountResponse]
      def update(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request_data = DFS::Accounts::Types::UpdateOneAccountRequest.new(params).to_h
        non_body_param_names = %w[account_id]
        body = request_data.except(*non_body_param_names)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "accounts/#{URI.encode_uri_component(params[:account_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : DFS::Types::UpdateOneAccountResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns the URL of a customer's Account Management Portal.
      #
      # To direct customers to land on the **Subscriptions** tab instead of the **Orders** tab, append
      # <code>#/subscriptions</code> to the URL returned in the API response.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :account_id
      # @option params [Integer, nil] :session_expire_minutes
      #
      # @example
      #   client.accounts.retrieve_authenticate(account_id: "abcDEFgHiJklM1N-3OP9q")
      #
      # @return [DFS::Types::AuthenticateAccount]
      def retrieve_authenticate(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["sessionExpireMinutes"] = params[:session_expire_minutes] if params.key?(:session_expire_minutes)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "accounts/#{URI.encode_uri_component(params[:account_id].to_s)}/authenticate",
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
          (response.body.to_s.empty? ? nil : DFS::Types::AuthenticateAccount.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
