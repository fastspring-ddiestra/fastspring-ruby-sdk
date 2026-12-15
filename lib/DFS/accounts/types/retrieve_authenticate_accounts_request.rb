# frozen_string_literal: true

module DFS
  module Accounts
    module Types
      class RetrieveAuthenticateAccountsRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: false, nullable: false

        field :session_expire_minutes, -> { Integer }, optional: true, nullable: false, api_name: "sessionExpireMinutes"
      end
    end
  end
end
