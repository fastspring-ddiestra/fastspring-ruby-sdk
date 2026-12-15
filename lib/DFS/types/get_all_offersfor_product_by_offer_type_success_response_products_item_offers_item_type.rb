# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemType
      extend DFS::Internal::Types::Enum

      ADDON = "addon"
      ALTERNATIVES = "alternatives"
      CROSS_SELL = "cross-sell"
      CROSSGRADE = "crossgrade"
      DOWNGRADE = "downgrade"
      DOWNSELL = "downsell"
      UPSELL = "upsell"
      UPGRADE = "upgrade"
    end
  end
end
