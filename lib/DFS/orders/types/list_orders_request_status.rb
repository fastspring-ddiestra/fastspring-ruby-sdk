# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Orders
    module Types
      module ListOrdersRequestStatus
        extend DFS::Internal::Types::Enum

        COMPLETED = "completed"
        CANCELED = "canceled"
        FAILED = "failed"
      end
    end
  end
end
