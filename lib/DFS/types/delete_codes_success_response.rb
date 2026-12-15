# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class DeleteCodesSuccessResponse < Internal::Types::Model
      field :coupon, -> { String }, optional: true, nullable: false

      field :codes_deleted, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "codes deleted"

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { DFS::Types::DeleteCodesSuccessResponseResult }, optional: true, nullable: false

      field :error, -> { String }, optional: true, nullable: false
    end
  end
end
