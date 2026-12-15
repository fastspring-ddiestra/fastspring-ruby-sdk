# frozen_string_literal: true

module DFS
  module Products
    module Offers
      module Types
        class RetrieveOffersRequest < Internal::Types::Model
          field :product_path, -> { String }, optional: false, nullable: false

          field :type, -> { DFS::Products::Offers::Types::RetrieveOffersRequestType }, optional: true, nullable: false
        end
      end
    end
  end
end
