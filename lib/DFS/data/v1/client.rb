# frozen_string_literal: true

module DFS
  module Data
    module V1
      class Client
        # @param client [DFS::Internal::Http::RawClient]
        #
        # @return [void]
        def initialize(client:)
          @client = client
        end

        # Generates a subscription report.
        #
        # You can apply filters on date range, country name, product name, and product path. For each filtered variable,
        # you can define the columns you want to include in your report and how to group results.
        #
        # @param request_options [Hash]
        # @param params [DFS::Data::V1::Types::GenerateSubscriptionReportRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        #
        # @example
        #   client.data.v1.generate_subscription_report(
        #     filter: {
        #       startDate: "2026-10-01",
        #       endDate: "2026-10-31"
        #     },
        #     report_columns: %w[product_path subscribers mrr],
        #     group_by: ["product_path"],
        #     page_count: 10,
        #     page_number: 1
        #   )
        #
        # @return [DFS::Data::V1::Types::GenerateSubscriptionReportV1Response]
        def generate_subscription_report(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "data/v1/subscription",
            body: DFS::Data::V1::Types::GenerateSubscriptionReportRequest.new(params).to_h,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise DFS::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : DFS::Data::V1::Types::GenerateSubscriptionReportV1Response.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            error_types = {
              403 => DFS::Types::AuthFailureResponse
            }
            error_body = DFS::Errors::ResponseError.load_error_body(code, response.body, error_types)
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Generates a revenue report.
        #
        # You can apply filters on date range, country name, product name, and product path. For each filtered variable,
        # you can define the columns you want to include in your report and how to group results.
        #
        # @param request_options [Hash]
        # @param params [DFS::Data::V1::Types::GenerateRevenueReportRequest]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        #
        # @example
        #   client.data.v1.generate_revenue_report(
        #     filter: {
        #       startDate: "2026-10-01",
        #       endDate: "2026-10-31"
        #     },
        #     report_columns: %w[Product_Path Income_in_USD],
        #     group_by: ["Product_Path"],
        #     page_count: 10,
        #     page_number: 1
        #   )
        #
        # @return [DFS::Data::V1::Types::GenerateRevenueReportV1Response]
        def generate_revenue_report(request_options: {}, **params)
          params = DFS::Internal::Types::Utils.normalize_keys(params)
          request = DFS::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "data/v1/revenue",
            body: DFS::Data::V1::Types::GenerateRevenueReportRequest.new(params).to_h,
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise DFS::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : DFS::Data::V1::Types::GenerateRevenueReportV1Response.load(response.body))
          else
            error_class = DFS::Errors::ResponseError.subclass_for_code(code)
            error_types = {
              403 => DFS::Types::AuthFailureResponse
            }
            error_body = DFS::Errors::ResponseError.load_error_body(code, response.body, error_types)
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # @return [DFS::Jobs::Client]
        def jobs
          @jobs ||= DFS::Data::V1::Jobs::Client.new(client: @client)
        end

        # @return [DFS::Util::Client]
        def util
          @util ||= DFS::Data::V1::Util::Client.new(client: @client)
        end

        # @return [DFS::Downloads::Client]
        def downloads
          @downloads ||= DFS::Data::V1::Downloads::Client.new(client: @client)
        end
      end
    end
  end
end
