# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostSubscriptionSyncResponse < Internal::Types::Model
      field :total_rows, -> { Integer }, optional: true, nullable: false, api_name: "totalRows"

      field :report, -> { Internal::Types::Array[DFS::Types::PostSubscriptionSyncResponseReportItem] }, optional: true, nullable: false

      field :request, -> { DFS::Types::PostSubscriptionSyncResponseRequest }, optional: true, nullable: false
    end
  end
end
