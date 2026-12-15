# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Settings related to subscription cancellation.
    class ResumeSubscriptionResponseCancellationSetting < Internal::Types::Model
      field :cancellation, -> { String }, optional: true, nullable: false

      field :interval_unit, -> { String }, optional: true, nullable: false, api_name: "intervalUnit"

      field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"
    end
  end
end
