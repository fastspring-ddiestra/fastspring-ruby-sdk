# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ListAllQuotesResponseEmbeddedQuotesItemStatusHistoryItem < Internal::Types::Model
      field :status_updated_to, -> { String }, optional: true, nullable: false, api_name: "statusUpdatedTo"

      field :status_updated_by_full_name, -> { String }, optional: true, nullable: false, api_name: "statusUpdatedByFullName"

      field :status_updated_by_email, -> { String }, optional: true, nullable: false, api_name: "statusUpdatedByEmail"

      field :status_updated_on, -> { String }, optional: true, nullable: false, api_name: "statusUpdatedOn"
    end
  end
end
