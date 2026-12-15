# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetEventsResponseDataItem < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :processed, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :created, -> { Integer }, optional: true, nullable: false

      field :type, -> { DFS::Types::EventType }, optional: true, nullable: false

      field :live, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :data, -> { DFS::Types::InnerData }, optional: true, nullable: false
    end
  end
end
