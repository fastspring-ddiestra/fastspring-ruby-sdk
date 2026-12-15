# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Title for the setup fee.
    class GetProductsByPthProductsItemPricingSetupFeeTitle < Internal::Types::Model
      field :en, -> { String }, optional: true, nullable: false
    end
  end
end
