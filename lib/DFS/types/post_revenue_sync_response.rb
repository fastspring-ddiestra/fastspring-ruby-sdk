# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostRevenueSyncResponse < Internal::Types::Model
      field :total_rows, -> { Integer }, optional: true, nullable: false, api_name: "totalRows"

      field :report, -> { Internal::Types::Array[DFS::Types::PostRevenueSyncResponseReportItem] }, optional: true, nullable: false

      field :request, -> { DFS::Types::PostRevenueSyncResponseRequest }, optional: true, nullable: false
    end
  end
end
