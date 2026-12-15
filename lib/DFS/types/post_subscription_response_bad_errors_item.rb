# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostSubscriptionResponseBadErrorsItem < Internal::Types::Model
      field :error_code, -> { String }, optional: true, nullable: false, api_name: "errorCode"

      field :field, -> { String }, optional: true, nullable: false

      field :message, -> { String }, optional: true, nullable: false

      field :rejected_value, -> { String }, optional: true, nullable: true, api_name: "rejectedValue"
    end
  end
end
