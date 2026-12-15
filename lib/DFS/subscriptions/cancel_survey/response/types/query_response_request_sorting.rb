# frozen_string_literal: true

require_relative "../../../../../DFS"

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        module Types
          class QueryResponseRequestSorting < Internal::Types::Model
            field :field, -> { DFS::Subscriptions::CancelSurvey::Response::Types::QueryResponseRequestSortingField }, optional: true, nullable: false

            field :order, -> { DFS::Subscriptions::CancelSurvey::Response::Types::QueryResponseRequestSortingOrder }, optional: true, nullable: false
          end
        end
      end
    end
  end
end
