# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class EventsUpdateError400NotFound < Internal::Types::Model
      field :events, -> { Internal::Types::Array[DFS::Types::EventsUpdateError400NotFoundEventsItem] }, optional: true, nullable: false
    end
  end
end
