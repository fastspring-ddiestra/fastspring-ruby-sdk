# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class CreateorupdateProductOffersError < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::CreateorupdateProductOffersErrorError }, optional: true, nullable: false
    end
  end
end
