# frozen_string_literal: true

module DFS
  module Events
    module Types
      class ListUnprocessedEventsRequest < Internal::Types::Model
        field :days, -> { Integer }, optional: true, nullable: false

        field :begin_, -> { String }, optional: true, nullable: false, api_name: "begin"

        field :end_, -> { String }, optional: true, nullable: false, api_name: "end"

        field :webhook, -> { String }, optional: true, nullable: false
      end
    end
  end
end
