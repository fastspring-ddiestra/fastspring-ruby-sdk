# frozen_string_literal: true

require_relative "../../../../../DFS"

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        module Types
          class QueryResponseRequestPagination < Internal::Types::Model
            field :limit, -> { Integer }, optional: false, nullable: false

            field :offset, -> { Integer }, optional: false, nullable: false
          end
        end
      end
    end
  end
end
