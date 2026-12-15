# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Subscriptions
    module ProformaInvoice
      module Types
        class CreateProformaInvoiceRequestPricingPrice < Internal::Types::Model
          field :usd, -> { Float }, optional: true, nullable: false, api_name: "USD"
        end
      end
    end
  end
end
