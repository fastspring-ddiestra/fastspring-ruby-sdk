# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Merchant contact details.
    class ProformaInvoiceResponseMerchantContact < Internal::Types::Model
      field :merchant_name, -> { String }, optional: true, nullable: false, api_name: "merchantName"

      field :merchant_address, -> { String }, optional: true, nullable: false, api_name: "merchantAddress"
    end
  end
end
