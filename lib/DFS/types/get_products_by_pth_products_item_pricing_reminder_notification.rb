# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Reminder notification settings.
    class GetProductsByPthProductsItemPricingReminderNotification < Internal::Types::Model
      field :enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :interval, -> { DFS::Types::GetProductsByPthProductsItemPricingReminderNotificationInterval }, optional: true, nullable: false

      field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"
    end
  end
end
