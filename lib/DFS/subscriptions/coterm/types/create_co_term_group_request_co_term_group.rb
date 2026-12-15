# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Subscriptions
    module Coterm
      module Types
        # Container for the group details.
        class CreateCoTermGroupRequestCoTermGroup < Internal::Types::Model
          field :display_name, -> { String }, optional: true, nullable: false, api_name: "displayName"

          field :subscriptions, -> { Internal::Types::Array[String] }, optional: true, nullable: false
        end
      end
    end
  end
end
