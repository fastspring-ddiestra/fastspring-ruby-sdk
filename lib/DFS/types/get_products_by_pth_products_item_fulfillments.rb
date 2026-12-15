# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details of fulfillment for the offer.
    class GetProductsByPthProductsItemFulfillments < Internal::Types::Model
      field :sub_auto_addon_file0, -> { DFS::Types::GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0 }, optional: true, nullable: false, api_name: "sub-auto-addon_file_0"
    end
  end
end
