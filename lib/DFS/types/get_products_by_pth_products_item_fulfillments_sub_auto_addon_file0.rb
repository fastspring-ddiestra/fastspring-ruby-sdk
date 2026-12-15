# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Fulfillment data for a specific item.
    class GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0 < Internal::Types::Model
      field :fulfillment, -> { String }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :applicability, -> { DFS::Types::GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Applicability }, optional: true, nullable: false

      field :display, -> { String }, optional: true, nullable: false

      field :url, -> { String }, optional: true, nullable: false

      field :size, -> { String }, optional: true, nullable: false

      field :behavior, -> { DFS::Types::GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Behavior }, optional: true, nullable: false

      field :previous, -> { Internal::Types::Array[String] }, optional: true, nullable: false
    end
  end
end
