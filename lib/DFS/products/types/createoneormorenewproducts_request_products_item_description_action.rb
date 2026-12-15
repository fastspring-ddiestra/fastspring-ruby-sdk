# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # A call to action related to the product, prompting the customer to take an action (e.g., purchase, learn more).
      class CreateoneormorenewproductsRequestProductsItemDescriptionAction < Internal::Types::Model
        field :en, -> { String }, optional: true, nullable: false
      end
    end
  end
end
