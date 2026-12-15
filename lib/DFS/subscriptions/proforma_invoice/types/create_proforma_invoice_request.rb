# frozen_string_literal: true

module DFS
  module Subscriptions
    module ProformaInvoice
      module Types
        class CreateProformaInvoiceRequest < Internal::Types::Model
          field :subscription, -> { String }, optional: false, nullable: false

          field :product, -> { String }, optional: false, nullable: false

          field :prorate, -> { Internal::Types::Boolean }, optional: false, nullable: false

          field :quantity, -> { Integer }, optional: false, nullable: false

          field :language, -> { DFS::Subscriptions::ProformaInvoice::Types::CreateProformaInvoiceRequestLanguage }, optional: true, nullable: false

          field :pricing, -> { DFS::Subscriptions::ProformaInvoice::Types::CreateProformaInvoiceRequestPricing }, optional: true, nullable: false
        end
      end
    end
  end
end
