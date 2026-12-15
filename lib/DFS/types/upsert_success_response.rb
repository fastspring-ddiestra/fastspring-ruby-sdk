# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class UpsertSuccessResponse < Internal::Types::Model
      field :coupon, -> { String }, optional: true, nullable: false

      field :action, -> { DFS::Types::UpsertSuccessResponseAction }, optional: true, nullable: false
    end
  end
end
