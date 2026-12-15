# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # Overdue notification settings.
      class CreateoneormorenewproductsRequestProductsItemPricingOverdueNotification < Internal::Types::Model
        field :enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :interval, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricingOverdueNotificationInterval }, optional: true, nullable: false

        field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"

        field :amount, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
