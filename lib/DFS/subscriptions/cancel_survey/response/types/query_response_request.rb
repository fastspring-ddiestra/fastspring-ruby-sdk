# frozen_string_literal: true

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        module Types
          class QueryResponseRequest < Internal::Types::Model
            field :start_date, -> { String }, optional: false, nullable: false, api_name: "startDate"

            field :end_date, -> { String }, optional: false, nullable: false, api_name: "endDate"

            field :product_path, -> { String }, optional: true, nullable: false, api_name: "productPath"

            field :pagination, -> { DFS::Subscriptions::CancelSurvey::Response::Types::QueryResponseRequestPagination }, optional: false, nullable: false

            field :sorting, -> { DFS::Subscriptions::CancelSurvey::Response::Types::QueryResponseRequestSorting }, optional: true, nullable: false
          end
        end
      end
    end
  end
end
