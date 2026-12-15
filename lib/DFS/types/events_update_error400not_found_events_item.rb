# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class EventsUpdateError400NotFoundEventsItem < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :event, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::EventsUpdateError400NotFoundEventsItemError }, optional: true, nullable: false
    end
  end
end
