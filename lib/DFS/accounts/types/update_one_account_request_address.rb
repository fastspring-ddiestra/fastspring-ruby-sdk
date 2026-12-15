# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Accounts
    module Types
      # Account holder address information
      class UpdateOneAccountRequestAddress < Internal::Types::Model
        field :address_line1, -> { String }, optional: true, nullable: false, api_name: "addressLine1"

        field :address_line2, -> { String }, optional: true, nullable: false, api_name: "addressLine2"

        field :city, -> { String }, optional: true, nullable: false

        field :region, -> { String }, optional: true, nullable: false

        field :region_custom, -> { String }, optional: true, nullable: false, api_name: "regionCustom"

        field :country, -> { String }, optional: true, nullable: false

        field :postal_code, -> { String }, optional: true, nullable: false, api_name: "postalCode"
      end
    end
  end
end
