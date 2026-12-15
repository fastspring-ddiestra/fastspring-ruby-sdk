# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Data
    module V1
      module Types
        class GenerateSubscriptionReportV1Response < Internal::Types::Model
          extend DFS::Internal::Types::Union

          member -> { DFS::Types::PostSubscriptionSyncResponse }

          member -> { DFS::Types::PostSubscriptionAsyncResponse }
        end
      end
    end
  end
end
