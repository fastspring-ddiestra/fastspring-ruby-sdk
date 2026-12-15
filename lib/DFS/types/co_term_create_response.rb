# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response returned upon successful creation of a group.
    class CoTermCreateResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :account_id, -> { String }, optional: true, nullable: false, api_name: "accountId"

      field :co_term_group, -> { DFS::Types::CoTermGroupObject }, optional: true, nullable: false, api_name: "coTermGroup"
    end
  end
end
