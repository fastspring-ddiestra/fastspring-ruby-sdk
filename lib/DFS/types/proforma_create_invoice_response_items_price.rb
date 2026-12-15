# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Price details.
    class ProformaCreateInvoiceResponseItemsPrice < Internal::Types::Model
      field :usd, -> { Float }, optional: true, nullable: false, api_name: "USD"
    end
  end
end
