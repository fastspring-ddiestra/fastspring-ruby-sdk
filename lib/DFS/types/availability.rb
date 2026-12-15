# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Active date range for the coupon. When omitted, the coupon has no
    # date restrictions. Returns `{}` in GET responses when not configured.
    #
    # Accepted date formats for both `start` and `end`:
    # - ISO 8601: `2026-06-01T00:00:00Z`
    # - Date only: `2026-06-01`
    # - Date and time: `2026-06-01 00:00`
    #
    # Validation rules:
    # - `start` must not be a past date.
    # - `end` must not be a past date.
    # - `end` must be after `start`.
    class Availability < Internal::Types::Model
      field :start, -> { String }, optional: true, nullable: false

      field :end_, -> { String }, optional: true, nullable: false, api_name: "end"
    end
  end
end
