# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostReturns400ErrorResponseReturnsItem < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :return_, -> { String }, optional: true, nullable: false, api_name: "return"

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::PostReturns400ErrorResponseReturnsItemError }, optional: true, nullable: false
    end
  end
end
