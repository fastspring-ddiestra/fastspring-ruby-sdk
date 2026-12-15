# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Spring Security's default error body, sent by the quote, invoice and data services on authentication failures.
    class AuthFailureResponse < Internal::Types::Model
      field :timestamp, -> { DFS::Types::AuthFailureResponseTimestamp }, optional: true, nullable: false

      field :status, -> { Integer }, optional: true, nullable: false

      field :error, -> { String }, optional: true, nullable: false

      field :message, -> { String }, optional: true, nullable: false

      field :path, -> { String }, optional: true, nullable: false
    end
  end
end
