# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details about the payment reminder interval.
    class ResumeSubscriptionResponsePaymentReminder < Internal::Types::Model
      field :interval_unit, -> { String }, optional: true, nullable: false, api_name: "intervalUnit"

      field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"
    end
  end
end
