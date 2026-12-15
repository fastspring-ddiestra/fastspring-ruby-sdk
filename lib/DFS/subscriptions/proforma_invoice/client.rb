# frozen_string_literal: true

module DFS
  module Subscriptions
    module ProformaInvoice
      class Client
        # @param client [DFS::Internal::Http::RawClient]
        #
        # @return [void]
        def initialize(client:)
          @client = client
        end

        # Creates a new proforma invoice that reflects changes you want to make to a subscription.
        #
        # @param request_options [Hash]
        # @param params [DFS::Subscriptions::ProformaInvoice::Types::CreateProformaInvoiceRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        #
        # @example
        #   client.subscriptions.proforma_invoice.create(
        #     subscription: "1abc2DE_FGhIjKLm3NoPQR",
        #     product: "subscription1monthly",
        #     prorate: false,
        #     quantity: 2
        #   )
        #
        # @return [DFS::Types::ProformaCreateInvoiceResponse]
        def create(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "subscriptions/proformaInvoice",
            body: DFS::Subscriptions::ProformaInvoice::Types::CreateProformaInvoiceRequest.new(params).to_h,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise DFS::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : DFS::Types::ProformaCreateInvoiceResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            error_types = {
              405 => DFS::Types::Proforma405Response
            }
            error_body = DFS::Errors::ResponseError.load_error_body(code, response.body, error_types)
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Retrieves a proforma invoice for the given `subscription_id`.
        #
        # The invoice FastSpring returns provides an estimate of charges for the upcoming billing period, without taking
        # into account any proposed changes to the plan.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :subscription_id
        # @option params [DFS::Subscriptions::ProformaInvoice::Types::RetrieveProformaInvoiceRequestLang, nil] :lang
        #
        # @example
        #   client.subscriptions.proforma_invoice.retrieve(subscription_id: "1abc2DE_FGhIjKLm3NoPQR")
        #
        # @return [DFS::Types::ProformaInvoiceResponse]
        def retrieve(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params["lang"] = params[:lang] if params.key?(:lang)

          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "subscriptions/proformaInvoice/#{URI.encode_uri_component(params[:subscription_id].to_s)}",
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
            (response.body.to_s.empty? ? nil : DFS::Types::ProformaInvoiceResponse.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            error_types = {
              405 => DFS::Types::Proforma405Response
            }
            error_body = DFS::Errors::ResponseError.load_error_body(code, response.body, error_types)
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end
      end
    end
  end
end
