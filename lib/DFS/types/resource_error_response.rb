# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Error body returned by the account, order, product and subscription resources.
    class ResourceErrorResponse < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :account, -> { String }, optional: true, nullable: false

      field :action, -> { String }, optional: false, nullable: false

      field :result, -> { DFS::Types::ResourceErrorResponseResult }, optional: false, nullable: false

      field :error, -> { Internal::Types::Hash[String, String] }, optional: false, nullable: false
    end
  end
end
