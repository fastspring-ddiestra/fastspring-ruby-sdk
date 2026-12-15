# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details about overdue payment settings.
    class ResumeSubscriptionResponsePaymentOverdue < Internal::Types::Model
      field :interval_unit, -> { String }, optional: true, nullable: false, api_name: "intervalUnit"

      field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"

      field :total, -> { Integer }, optional: true, nullable: false

      field :sent, -> { Integer }, optional: true, nullable: false
    end
  end
end
