# frozen_string_literal: true

module DFS
  module Events
    module Types
      class UpdateasingleeventRequest < Internal::Types::Model
        field :event_id, -> { String }, optional: false, nullable: false

        field :processed, -> { Internal::Types::Boolean }, optional: false, nullable: false
      end
    end
  end
end
