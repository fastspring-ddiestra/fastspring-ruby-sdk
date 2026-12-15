# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class AuthenticateAccountError400Error < Internal::Types::Model
      field :account, -> { String }, optional: true, nullable: false
    end
  end
end
