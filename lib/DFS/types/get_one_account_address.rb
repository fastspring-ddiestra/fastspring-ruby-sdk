# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetOneAccountAddress < Internal::Types::Model
      field :address_line1, -> { String }, optional: true, nullable: false, api_name: "addressLine1"

      field :address_line2, -> { String }, optional: true, nullable: false, api_name: "addressLine2"

      field :city, -> { String }, optional: true, nullable: false

      field :region, -> { String }, optional: true, nullable: false

      field :region_custom, -> { String }, optional: true, nullable: false, api_name: "regionCustom"

      field :postal_code, -> { String }, optional: true, nullable: false, api_name: "postalCode"

      field :company, -> { String }, optional: true, nullable: false
    end
  end
end
