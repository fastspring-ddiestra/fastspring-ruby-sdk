# frozen_string_literal: true

module DFS
  module Accounts
    module Types
      class CreateOneAccountRequest < Internal::Types::Model
        field :contact, -> { DFS::Accounts::Types::CreateOneAccountRequestContact }, optional: false, nullable: false

        field :language, -> { String }, optional: true, nullable: false

        field :country, -> { String }, optional: true, nullable: false

        field :lookup, -> { DFS::Accounts::Types::CreateOneAccountRequestLookup }, optional: true, nullable: false
      end
    end
  end
end
