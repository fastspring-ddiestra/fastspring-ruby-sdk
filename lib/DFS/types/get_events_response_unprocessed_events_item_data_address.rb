# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Address details associated with the account.
    class GetEventsResponseUnprocessedEventsItemDataAddress < Internal::Types::Model
      field :address_line1, -> { String }, optional: true, nullable: false, api_name: "addressLine1"

      field :address_line2, -> { String }, optional: true, nullable: false, api_name: "addressLine2"

      field :city, -> { String }, optional: true, nullable: false

      field :country, -> { String }, optional: true, nullable: false

      field :postal_code, -> { String }, optional: true, nullable: false, api_name: "postalCode"

      field :region, -> { String }, optional: true, nullable: false

      field :region_custom, -> { String }, optional: true, nullable: false, api_name: "regionCustom"

      field :company, -> { String }, optional: true, nullable: false
    end
  end
end
