# frozen_string_literal: true

module DFS
  module Subscriptions
    class Client
      # @param client [DFS::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns a list of all subscription IDs.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :account_id
      # @option params [String, nil] :begin_
      # @option params [String, nil] :end_
      # @option params [DFS::Subscriptions::Types::ListSubscriptionsRequestEvent, nil] :event
      # @option params [String, nil] :products
      # @option params [DFS::Subscriptions::Types::ListSubscriptionsRequestScope, nil] :scope
      # @option params [DFS::Subscriptions::Types::ListSubscriptionsRequestStatus, nil] :status
      # @option params [Integer, nil] :page
      # @option params [Integer, nil] :limit
      #
      # @example
      #   client.subscriptions.list(
      #     account_id: "abCdE1FGH2Hij3KLMnOpqR",
      #     begin_: "2025-01-01",
      #     end_: "2025-12-31",
      #     products: "product-12345",
      #     page: 1,
      #     limit: 50
      #   )
      #
      # @return [DFS::Types::GetAllSubscriptionsInstancesResponse]
      def list(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["accountId"] = params[:account_id] if params.key?(:account_id)
        query_params["begin"] = params[:begin_] if params.key?(:begin_)
        query_params["end"] = params[:end_] if params.key?(:end_)
        query_params["event"] = params[:event] if params.key?(:event)
        query_params["products"] = params[:products] if params.key?(:products)
        query_params["scope"] = params[:scope] if params.key?(:scope)
        query_params["status"] = params[:status] if params.key?(:status)
        query_params["page"] = params[:page] if params.key?(:page)
        query_params["limit"] = params[:limit] if params.key?(:limit)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "subscriptions",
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
          (response.body.to_s.empty? ? nil : DFS::Types::GetAllSubscriptionsInstancesResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates active subscriptions, including product changes, discounts, add-ons, renewal settings, and more.
      #
      # @param request_options [Hash]
      # @param params [DFS::Subscriptions::Types::UpdateSubscriptionsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.subscriptions.update(subscriptions: [{
      #     subscription: "aBCDE12fGH3iJkL4mNOpqr",
      #     product: "new-monthly-subscription",
      #     quantity: 1,
      #     coupons: ["coupon_code"],
      #     prorate: true
      #   }])
      #
      # @return [DFS::Types::UpdateSubscriptionResponse]
      def update(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "subscriptions",
          body: DFS::Subscriptions::Types::UpdateSubscriptionsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::UpdateSubscriptionResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Generates a preview of the estimated charges, credits, or refunds for a subscription before making any changes.
      #
      # This endpoint returns a prorated estimate for only one subscription per request.
      #
      # @param request_options [Hash]
      # @param params [DFS::Subscriptions::Types::EstimateSubscriptionsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.subscriptions.estimate(
      #     subscription: "aBCDE12fGH3iJkL4mNOpqr",
      #     product: "hulu",
      #     quantity: 1,
      #     pricing: {
      #       price: {
      #         USD: 50,
      #         EUR: 45
      #       }
      #     },
      #     addons: [{
      #       product: "extra-storage",
      #       quantity: 2,
      #       pricing: {
      #         price: {
      #           USD: 5,
      #           EUR: 4.5
      #         }
      #       }
      #     }],
      #     prorate: true,
      #     coupons: ["20AMOFF"]
      #   )
      #
      # @return [DFS::Types::EstimateSubscriptionSuccessResponse]
      def estimate(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "subscriptions/estimate",
          body: DFS::Subscriptions::Types::EstimateSubscriptionsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::EstimateSubscriptionSuccessResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Transfers up to 20 subscriptions from a source account to a target account within the same `siteId`.
      #
      #
      #   - `sourceAccountId` and `targetAccountId` (if provided) must reference the same `siteId`.
      #   - A maximum of 20 subscriptions can be transferred per request.
      #
      #
      # In the “Try It!” panel, open the **EXAMPLES** dropdown to select a request example:
      #
      #
      # | **Request example**             | **When to use it**
      # |
      # | ---------------------------- |
      # ---------------------------------------------------------------------------------------------------------- |
      # | New Account Transfer     | Create a new target account **and** transfer subscriptions in one call.
      # |
      # | Existing Account Transfer | Transfer subscriptions to an **existing** target account.
      # |
      #
      # @param request_options [Hash]
      # @param params [DFS::Subscriptions::Types::TransferSubscriptionsRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.subscriptions.transfer(
      #     initiated_by: "first.last@domain.com",
      #     source_account_id: "aAB0cdefGHiJkL0m8n8OpQ",
      #     target_account: {
      #       email: "first.last@domain.com",
      #       account: {
      #         firstName: "First",
      #         lastName: "Last",
      #         company: "Company Name",
      #         phone: "555-555-5555",
      #         language: "en",
      #         address: {
      #           line1: "123 Main Street",
      #           city: "Santa Barbara",
      #           region: "US-CA",
      #           country: "US",
      #           postalCode: "93101"
      #         }
      #       }
      #     },
      #     subscriptions: %w[1abc2DE_FGhIjKLm3NoPQR 12cDfgHIjKLmNOPqRs_tUV]
      #   )
      #
      # @return [DFS::Types::TransferSubscriptionSuccessResponse]
      def transfer(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "subscriptions/transfer",
          body: DFS::Subscriptions::Types::TransferSubscriptionsRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::TransferSubscriptionSuccessResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Retrieves the details of a subscription with the given `subscription_id`.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :subscription_id
      # @option params [String, nil] :account_id
      # @option params [String, nil] :begin_
      # @option params [String, nil] :end_
      # @option params [DFS::Subscriptions::Types::RetrieveSubscriptionsRequestEvent, nil] :event
      # @option params [String, nil] :products
      # @option params [DFS::Subscriptions::Types::RetrieveSubscriptionsRequestScope, nil] :scope
      # @option params [DFS::Subscriptions::Types::RetrieveSubscriptionsRequestStatus, nil] :status
      #
      # @example
      #   client.subscriptions.retrieve(
      #     subscription_id: "1abc2DE_FGhIjKLm3NoPQR",
      #     account_id: "abCdE1FGH2Hij3KLMnOpqR",
      #     begin_: "2025-01-01",
      #     end_: "2025-12-31",
      #     products: "product-12345"
      #   )
      #
      # @return [DFS::Types::GetASubscriptionResponse]
      def retrieve(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["accountId"] = params[:account_id] if params.key?(:account_id)
        query_params["begin"] = params[:begin_] if params.key?(:begin_)
        query_params["end"] = params[:end_] if params.key?(:end_)
        query_params["event"] = params[:event] if params.key?(:event)
        query_params["products"] = params[:products] if params.key?(:products)
        query_params["scope"] = params[:scope] if params.key?(:scope)
        query_params["status"] = params[:status] if params.key?(:status)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "subscriptions/#{URI.encode_uri_component(params[:subscription_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : DFS::Types::GetASubscriptionResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Cancels an active subscription with the given `subscription_id`.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :subscription_id
      # @option params [Integer, nil] :billing_period
      #
      # @example
      #   client.subscriptions.cancel(subscription_id: "1abc2DE_FGhIjKLm3NoPQR")
      #
      # @return [DFS::Types::CancelSubscriptionResponse]
      def cancel(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["billingPeriod"] = params[:billing_period] if params.key?(:billing_period)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "subscriptions/#{URI.encode_uri_component(params[:subscription_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : DFS::Types::CancelSubscriptionResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns an array of order objects associated with the given `subscription_id`.
      #
      # Each order object provides detailed information about transactions related to the subscription, including:
      # - **Original Order**: The initial purchase associated with the subscription.
      # - **Rebills**: Recurring transactions for subscription renewals.
      # - **Prorations and Edits**: Transactions related to prorated adjustments or subscription changes.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :subscription_id
      #
      # @example
      #   client.subscriptions.list_entries(subscription_id: "1abc2DE_FGhIjKLm3NoPQR")
      #
      # @return [Array[DFS::Types::SubscriptionEntriesResponseItem]]
      def list_entries(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "subscriptions/#{URI.encode_uri_component(params[:subscription_id].to_s)}/entries",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::SubscriptionEntriesResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Charges a customer for their [managed
      # subscription](https://developer.fastspring.com/docs/managed-subscriptions-and-usage-based-billing).
      #
      # This API processes charges immediately and sends notifications to the customer. It is used for managed
      # subscriptions that rely on seller actions for charges, reminders, and deactivation, with no internal
      # subscription date tracking.
      #
      # For large rebill volumes (e.g., January 1st annual renewals), we recommend to divide workloads into batches and
      # call the endpoint sequentially, waiting for each batch to complete.Partial failures in a batch are detailed in
      # the response for each subscription.
      #
      # **Note:** Routine payment failures (e.g., insufficient funds, soft decline) are now returned with a `200` status
      # instead of `400`. The per-subscription `result` field indicates whether that subscription succeeded or failed;
      # see the `error` object for failure details. `400` is now reserved for requests that were rejected outright — a
      # hard decline blocking retry until the payment method is updated, or a subscription that has exceeded its max
      # retry limit.
      #
      # @param request_options [Hash]
      # @param params [DFS::Subscriptions::Types::ChargeSubscriptionRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.subscriptions.rebill(subscriptions: [{
      #     subscription: "subscription-id"
      #   }])
      #
      # @return [DFS::Types::ChargeSubscriptionResponse]
      def rebill(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "subscriptions/charge",
          body: DFS::Subscriptions::Types::ChargeSubscriptionRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::ChargeSubscriptionResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Pauses a subscription with the given `subscription_id`.
      #
      # The subscription pauses on the next billing cycle date and transitions to a "paused" status instead of charging
      # the customer.
      #
      # @param request_options [Hash]
      # @param params [DFS::Subscriptions::Types::PauseSubscriptionRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :subscription_id
      #
      # @example
      #   client.subscriptions.pause(
      #     subscription_id: "1abc2DE_FGhIjKLm3NoPQR",
      #     pause_period_count: 2
      #   )
      #
      # @return [DFS::Types::PauseSubscriptionResponse]
      def pause(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request_data = DFS::Subscriptions::Types::PauseSubscriptionRequest.new(params).to_h
        non_body_param_names = %w[subscription_id]
        body = request_data.except(*non_body_param_names)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "subscriptions/#{URI.encode_uri_component(params[:subscription_id].to_s)}/pause",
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
          (response.body.to_s.empty? ? nil : DFS::Types::PauseSubscriptionResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Resumes a subscription that has been scheduled for a pause.
      #
      # If you cancel an upcoming pause, FastSpring will immediately charge the customer and start a new billing cycle.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :subscription_id
      #
      # @example
      #   client.subscriptions.resume(subscription_id: "1abc2DE_FGhIjKLm3NoPQR")
      #
      # @return [DFS::Types::ResumeSubscriptionResponse]
      def resume(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "subscriptions/#{URI.encode_uri_component(params[:subscription_id].to_s)}/resume",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::ResumeSubscriptionResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a session that allows a buyer to reactivate a trial subscription and convert it to a paid subscription.
      #
      # **Preconditions:**
      #
      # - The subscription is a trial without any payment method added.
      # - The subscription was deactivated because the trial period ended without a payment method being added.
      # - The subscription conversion period is still active.
      # - Conversion is enabled for the subscription.
      # - The reactivation request is made within the allowed conversion period: Deactivation date + conversion days <=
      # API call date.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :subscription_id
      #
      # @example
      #   client.subscriptions.convert(subscription_id: "1abc2DE_FGhIjKLm3NoPQR")
      #
      # @return [DFS::Types::ConvertExpiredTrialWithoutPaymentMethodResponse]
      def convert(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "subscriptions/#{URI.encode_uri_component(params[:subscription_id].to_s)}/convert",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::ConvertExpiredTrialWithoutPaymentMethodResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns an array of subscription plan change history entries, detailing what changed, when the change occurred,
      # and how it was modified.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :subscription_id
      # @option params [DFS::Subscriptions::Types::ListHistorySubscriptionsRequestScope, nil] :scope
      # @option params [DFS::Subscriptions::Types::ListHistorySubscriptionsRequestOrder, nil] :order
      #
      # @example
      #   client.subscriptions.list_history(subscription_id: "1abc2DE_FGhIjKLm3NoPQR")
      #
      # @return [DFS::Types::SubscriptionHistoryResponse]
      def list_history(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["scope"] = params[:scope] if params.key?(:scope)
        query_params["order"] = params[:order] if params.key?(:order)

        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "subscriptions/#{URI.encode_uri_component(params[:subscription_id].to_s)}/history",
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
          (response.body.to_s.empty? ? nil : DFS::Types::SubscriptionHistoryResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # @return [DFS::Coterm::Client]
      def coterm
        @coterm ||= DFS::Subscriptions::Coterm::Client.new(client: @client)
      end

      # @return [DFS::ProformaInvoice::Client]
      def proforma_invoice
        @proforma_invoice ||= DFS::Subscriptions::ProformaInvoice::Client.new(client: @client)
      end

      # @return [DFS::CancelSurvey::Client]
      def cancel_survey
        @cancel_survey ||= DFS::Subscriptions::CancelSurvey::Client.new(client: @client)
      end
    end
  end
end
