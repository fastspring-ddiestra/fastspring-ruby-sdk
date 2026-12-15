# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetJobIDResponseBad < Internal::Types::Model
      field :status, -> { String }, optional: true, nullable: false

      field :timestamp, -> { String }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :message, -> { String }, optional: true, nullable: false

      field :details, -> { String }, optional: true, nullable: true

      field :errors, -> { Internal::Types::Array[DFS::Types::GetJobIDResponseBadErrorsItem] }, optional: true, nullable: false
    end
  end
end
