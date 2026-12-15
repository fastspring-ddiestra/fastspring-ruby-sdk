# frozen_string_literal: true

module DFS
  module Accounts
    module Types
      class RetrieveAccountsRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
