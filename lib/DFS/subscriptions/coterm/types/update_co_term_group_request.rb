# frozen_string_literal: true

module DFS
  module Subscriptions
    module Coterm
      module Types
        class UpdateCoTermGroupRequest < Internal::Types::Model
          field :coterm_group_id, -> { String }, optional: false, nullable: false, api_name: "cotermGroupId"

          field :action, -> { DFS::Subscriptions::Coterm::Types::UpdateCoTermGroupRequestAction }, optional: false, nullable: false

          field :display_name, -> { String }, optional: true, nullable: false, api_name: "displayName"

          field :preview, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :prorate, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :subscriptions, -> { Internal::Types::Array[String] }, optional: false, nullable: false
        end
      end
    end
  end
end
