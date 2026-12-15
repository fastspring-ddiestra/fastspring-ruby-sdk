# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Accounts
    module Types
      module ListAccountsRequestSubscriptions
        extend DFS::Internal::Types::Enum

        ACTIVE = "active"
        ENDED = "ended"
        CANCELED = "canceled"
        STARTED = "started"
      end
    end
  end
end
