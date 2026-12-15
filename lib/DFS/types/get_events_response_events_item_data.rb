# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Detailed data associated with the event.
    class GetEventsResponseEventsItemData < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :account, -> { String }, optional: true, nullable: false

      field :contact, -> { DFS::Types::GetEventsResponseEventsItemDataContact }, optional: true, nullable: false

      field :address, -> { DFS::Types::GetEventsResponseEventsItemDataAddress }, optional: true, nullable: false

      field :language, -> { String }, optional: true, nullable: false

      field :country, -> { String }, optional: true, nullable: false

      field :lookup, -> { DFS::Types::GetEventsResponseEventsItemDataLookup }, optional: true, nullable: false

      field :url, -> { String }, optional: true, nullable: false
    end
  end
end
