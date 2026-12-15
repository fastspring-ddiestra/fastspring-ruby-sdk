# frozen_string_literal: true

module DFS
  module Webhooks
    module Types
      class UpdateKeySecretWebhooksRequest < Internal::Types::Model
        field :url, -> { String }, optional: false, nullable: false

        field :hmac_secret, -> { String }, optional: false, nullable: false, api_name: "hmacSecret"
      end
    end
  end
end
