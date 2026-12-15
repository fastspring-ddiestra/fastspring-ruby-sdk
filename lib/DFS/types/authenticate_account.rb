# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class AuthenticateAccount < Internal::Types::Model
      field :accounts, -> { Internal::Types::Array[DFS::Types::RetrieveAuthenticateAccount] }, optional: true, nullable: false
    end
  end
end
