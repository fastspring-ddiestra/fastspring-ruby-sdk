# frozen_string_literal: true

require_relative "../../../../../DFS"

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        module Types
          module QueryResponseRequestSortingOrder
            extend DFS::Internal::Types::Enum

            ASC = "asc"
            DESC = "desc"
          end
        end
      end
    end
  end
end
