# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Payment details associated with the return.
    class PostReturnsResponseReturnsItemPayment < Internal::Types::Model
      field :type, -> { String }, optional: true, nullable: false

      field :card_ending, -> { String }, optional: true, nullable: false, api_name: "cardEnding"
    end
  end
end
