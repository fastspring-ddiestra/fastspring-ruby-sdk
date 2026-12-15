# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Reason for the setup fee.
    class GetAllProductPriceSuccessResponseProductsItemPricingUsSetupFeeReason < Internal::Types::Model
      field :en, -> { String }, optional: true, nullable: false
    end
  end
end
