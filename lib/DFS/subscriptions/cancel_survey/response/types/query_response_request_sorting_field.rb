# frozen_string_literal: true

require_relative "../../../../../DFS"

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        module Types
          module QueryResponseRequestSortingField
            extend DFS::Internal::Types::Enum

            CREATION_TIME = "creationTime"
            REASON_ID = "reasonId"
          end
        end
      end
    end
  end
end
