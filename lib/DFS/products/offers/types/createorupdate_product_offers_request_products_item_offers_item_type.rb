# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Products
    module Offers
      module Types
        module CreateorupdateProductOffersRequestProductsItemOffersItemType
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
  end
end
