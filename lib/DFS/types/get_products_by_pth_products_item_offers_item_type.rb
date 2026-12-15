# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module GetProductsByPthProductsItemOffersItemType
      extend DFS::Internal::Types::Enum

      UPSELL = "upsell"
      DOWNSELL = "downsell"
      CROSS_SELL = "cross-sell"
      UPGRADE = "upgrade"
      CROSSGRADE = "crossgrade"
      DOWNGRADE = "downgrade"
      ADDON = "addon"
      ALTERNATIVES = "alternatives"
    end
  end
end
