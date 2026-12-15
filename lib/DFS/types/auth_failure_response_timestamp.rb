# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # When the request was rejected. The invoice service returns epoch milliseconds (for example `1795609058048`); the
    # quote and data services return an ISO 8601 string (for example `2026-11-25T12:17:33.195+00:00`).
    class AuthFailureResponseTimestamp < Internal::Types::Model
      extend DFS::Internal::Types::Union

      member -> { Integer }

      member -> { String }
    end
  end
end
