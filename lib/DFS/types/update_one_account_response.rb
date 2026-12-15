# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class UpdateOneAccountResponse < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :account, -> { String }, optional: true, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :accounts, -> { Internal::Types::Array[DFS::Types::RetrieveUpdateAccountResponse] }, optional: true, nullable: false
    end
  end
end
