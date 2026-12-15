# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Detailed error messages for the invalid fields.
    class BadRequestErrorBodyError < Internal::Types::Model
      field :url, -> { String }, optional: true, nullable: false

      field :hmac_secret, -> { String }, optional: true, nullable: false, api_name: "hmacSecret"
    end
  end
end
