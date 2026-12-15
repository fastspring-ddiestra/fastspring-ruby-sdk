# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Products
    module Offers
      module Types
        class CreateorupdateProductOffersRequestProductsItemOffersItemDisplay < Internal::Types::Model
          field :en, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
