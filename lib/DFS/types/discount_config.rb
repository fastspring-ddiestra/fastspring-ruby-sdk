# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Discount type and amount configuration.
    class DiscountConfig < Internal::Types::Model
      field :type, -> { DFS::Types::DiscountConfigType }, optional: true, nullable: false

      field :percent, -> { Float }, optional: true, nullable: false

      field :amount, -> { DFS::Types::DiscountConfigAmount }, optional: true, nullable: false
    end
  end
end
