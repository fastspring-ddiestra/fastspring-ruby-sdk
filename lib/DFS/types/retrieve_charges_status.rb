# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module RetrieveChargesStatus
      extend DFS::Internal::Types::Enum

      SUCCESSFUL = "successful"
      FAILED = "failed"
    end
  end
end
