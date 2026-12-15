# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class BadRequestErrorBody < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::BadRequestErrorBodyError }, optional: true, nullable: false
    end
  end
end
