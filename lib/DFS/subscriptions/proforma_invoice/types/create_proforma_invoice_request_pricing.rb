# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Subscriptions
    module ProformaInvoice
      module Types
        class CreateProformaInvoiceRequestPricing < Internal::Types::Model
          field :price, -> { DFS::Subscriptions::ProformaInvoice::Types::CreateProformaInvoiceRequestPricingPrice }, optional: true, nullable: false
        end
      end
    end
  end
end
