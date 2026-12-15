# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class AuthenticateAccountError < Internal::Types::Model
      field :accounts, -> { Internal::Types::Array[DFS::Types::AuthenticateAccountError400] }, optional: true, nullable: false
    end
  end
end
