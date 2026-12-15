# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Address details used for invoice delivery and billing.
    class Address < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :address_line1, -> { String }, optional: true, nullable: false, api_name: "addressLine1"

      field :address_line2, -> { String }, optional: true, nullable: false, api_name: "addressLine2"

      field :city, -> { String }, optional: true, nullable: false

      field :region, -> { String }, optional: true, nullable: false

      field :postal_code, -> { String }, optional: true, nullable: false, api_name: "postalCode"

      field :country, -> { String }, optional: true, nullable: false

      field :region_custom, -> { String }, optional: true, nullable: true, api_name: "regionCustom"

      field :address_service_id, -> { String }, optional: true, nullable: false, api_name: "addressServiceId"
    end
  end
end
