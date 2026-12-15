# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class AddCodesSuccessResponse < Internal::Types::Model
      field :coupon, -> { String }, optional: true, nullable: false

      field :codes, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :result, -> { DFS::Types::AddCodesSuccessResponseResult }, optional: true, nullable: false

      field :error, -> { String }, optional: true, nullable: false
    end
  end
end
