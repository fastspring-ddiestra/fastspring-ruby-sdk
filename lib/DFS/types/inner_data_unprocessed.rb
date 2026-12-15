# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Detailed data associated with the event.
    class InnerDataUnprocessed < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :account, -> { String }, optional: true, nullable: false

      field :contact, -> { DFS::Types::InnerDataUnprocessedContact }, optional: true, nullable: false

      field :address, -> { DFS::Types::InnerDataUnprocessedAddress }, optional: true, nullable: false

      field :language, -> { String }, optional: true, nullable: false

      field :country, -> { String }, optional: true, nullable: false

      field :lookup, -> { DFS::Types::InnerDataUnprocessedLookup }, optional: true, nullable: false

      field :url, -> { String }, optional: true, nullable: false
    end
  end
end
