# frozen_string_literal: true

module DFS
  module Invoices
    class Client
      # @param client [DFS::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Creates and finalizes a new invoice with custom contacts, items, pricing, and optional payment configuration.
      #
      # This endpoint returns a detailed invoice object, including totals, payment URLs, and contact metadata, based on
      # the request body provided.
      #
      # @param request_options [Hash]
      # @param params [DFS::Invoices::Types::InvoiceRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.invoices.create(
      #     currency_code: "USD",
      #     language_code: "en",
      #     auto_convert_payment_currency: true,
      #     contacts: [{
      #       contactType: "deliverTo",
      #       contact: {
      #         email: "recipient@example.com",
      #         firstName: "John",
      #         lastName: "Smith",
      #         phoneNumber: "+1 555 000-0001",
      #         companyName: "Example Company",
      #         website: "https://example.com"
      #       },
      #       address: {
      #         addressLine1: "123 Main Street",
      #         addressLine2: "Suite 100",
      #         city: "Metropolis",
      #         postalCode: "12345",
      #         country: "US"
      #       },
      #       organization: {
      #         organizationName: "Example Company",
      #         organizationType: "S Corporation"
      #       }
      #     }, {
      #       contactType: "billTo",
      #       contact: {
      #         email: "billing@example.com",
      #         firstName: "Jane",
      #         lastName: "Doe",
      #         phoneNumber: "+1 555 000-0002",
      #         companyName: "Sample Corp",
      #         website: "https://samplecorp.example",
      #         fullName: "Jane Doe"
      #       },
      #       address: {
      #         addressLine1: "456 Elm Street",
      #         addressLine2: "Building B",
      #         city: "Gotham",
      #         region: "CA",
      #         postalCode: "90210",
      #         country: "US"
      #       },
      #       organization: {
      #         organizationName: "Sample Corp",
      #         organizationType: "Corporation",
      #         organizationReference: "REF-001"
      #       }
      #     }],
      #     due_date: "2026-12-01T00:00:00Z",
      #     invoice_note: "Sample invoice note for reference.",
      #     invoice_items: [{
      #       productPath: "sample-product",
      #       quantity: 4,
      #       sku: "SKU-123",
      #       useCatalogPricing: true,
      #       display: "Sample Product Display Name",
      #       summary: "Short product summary here.",
      #       extendedItemDescription: "Extended product description with additional details."
      #     }],
      #     payment_method: "CARD",
      #     mode: "TEST",
      #     tags_json: "{\"costCenter\": \"CC-1042\", \"purchaseOrder\": \"PO-2026-Q2-0042\"}"
      #   )
      #
      # @return [DFS::Types::InvoicePostResponse]
      def create(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "invoices/paymentInvoice",
          body: DFS::Invoices::Types::InvoiceRequest.new(params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::InvoicePostResponse.load(response.body))
        else
          error_class = DFS::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            403 => DFS::Types::AuthFailureResponse
          }
          error_body = DFS::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Retrieves the full details of an invoice using its unique `invoiceId`.
      #
      # This endpoint returns all invoice metadata, contacts, items, organization info, and calculated financial totals
      # including tax, discount, and shipping.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :invoice_id
      #
      # @example
      #   client.invoices.retrieve(invoice_id: "ABCD0EF1GHIJKLMNOPQRSTUVWXYZ")
      #
      # @return [DFS::Types::InvoiceGetResponse]
      def retrieve(request_options: {}, **params)
        params = DFS::Internal::Types::Utils.normalize_keys(params)
        request = DFS::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "invoices/#{URI.encode_uri_component(params[:invoice_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise DFS::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : DFS::Types::InvoiceGetResponse.load(response.body))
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
