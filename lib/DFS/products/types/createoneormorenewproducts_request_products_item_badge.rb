# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # A term used to highlight the product's special status or importance, such as its ranking or recognition (e.g.,
      # "Best Value", "Editor's Choice").
      class CreateoneormorenewproductsRequestProductsItemBadge < Internal::Types::Model
        field :en, -> { String }, optional: true, nullable: false
      end
    end
  end
end
