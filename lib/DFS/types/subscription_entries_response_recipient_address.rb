# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Address details of the recipient.
    class SubscriptionEntriesResponseRecipientAddress < Internal::Types::Model
      field :city, -> { String }, optional: true, nullable: false

      field :region_code, -> { String }, optional: true, nullable: false, api_name: "regionCode"

      field :region_display, -> { String }, optional: true, nullable: false, api_name: "regionDisplay"

      field :region, -> { String }, optional: true, nullable: false

      field :postal_code, -> { String }, optional: true, nullable: false, api_name: "postalCode"

      field :country, -> { String }, optional: true, nullable: false

      field :display, -> { String }, optional: true, nullable: false
    end
  end
end
