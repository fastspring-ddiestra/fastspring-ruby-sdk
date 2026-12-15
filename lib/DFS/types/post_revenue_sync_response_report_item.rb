# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostRevenueSyncResponseReportItem < Internal::Types::Model
      field :coupon, -> { String }, optional: true, nullable: false

      field :company_name, -> { String }, optional: true, nullable: false

      field :country_name, -> { String }, optional: true, nullable: false

      field :country_iso, -> { String }, optional: true, nullable: false

      field :return_true_false, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end
