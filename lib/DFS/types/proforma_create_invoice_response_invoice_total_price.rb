# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Total price of the subscription.
    class ProformaCreateInvoiceResponseInvoiceTotalPrice < Internal::Types::Model
      field :usd, -> { Float }, optional: true, nullable: false, api_name: "USD"
    end
  end
end
