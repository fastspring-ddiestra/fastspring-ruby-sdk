# frozen_string_literal: true

require_relative "../../../../../DFS"

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        module Types
          class QueryResponseResponse < Internal::Types::Model
            field :total_records, -> { Integer }, optional: true, nullable: false, api_name: "totalRecords"

            field :total_pages, -> { Integer }, optional: true, nullable: false, api_name: "totalPages"

            field :surveys, -> { Internal::Types::Array[DFS::Subscriptions::CancelSurvey::Response::Types::QueryResponseResponseSurveysItem] }, optional: true, nullable: false
          end
        end
      end
    end
  end
end
