# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response returned after updating a group (Add/Remove).
    class CoTermUpdateResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :co_term_changes_result, -> { Internal::Types::Array[DFS::Types::SubscriptionChangeResult] }, optional: true, nullable: false, api_name: "coTermChangesResult"
    end
  end
end
