# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Data
    module V1
      module Types
        class GenerateRevenueReportV1Response < Internal::Types::Model
          extend DFS::Internal::Types::Union

          member -> { DFS::Types::PostRevenueSyncResponse }

          member -> { DFS::Types::PostRevenueAsyncResponse }
        end
      end
    end
  end
end
