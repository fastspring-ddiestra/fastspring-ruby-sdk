# frozen_string_literal: true

module DFS
  module Subscriptions
    module ProformaInvoice
      module Types
        class RetrieveProformaInvoiceRequest < Internal::Types::Model
          field :subscription_id, -> { String }, optional: false, nullable: false

          field :lang, -> { DFS::Subscriptions::ProformaInvoice::Types::RetrieveProformaInvoiceRequestLang }, optional: true, nullable: false
        end
      end
    end
  end
end
