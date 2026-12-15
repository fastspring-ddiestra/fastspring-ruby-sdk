# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class SubscriptionEntriesErrorResponse < Internal::Types::Model
      field :message, -> { String }, optional: true, nullable: false

      field :params, -> { Internal::Types::Array[String] }, optional: true, nullable: false
    end
  end
end
