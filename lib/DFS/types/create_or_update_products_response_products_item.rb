# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class CreateOrUpdateProductsResponseProductsItem < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :created_id, -> { String }, optional: true, nullable: false, api_name: "created.id"

      field :updated_id, -> { String }, optional: true, nullable: false, api_name: "updated.id"

      field :result, -> { String }, optional: true, nullable: false
    end
  end
end
