# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class EventsUpdateError400NotFoundEventsItemError < Internal::Types::Model
      field :order, -> { String }, optional: true, nullable: false
    end
  end
end
