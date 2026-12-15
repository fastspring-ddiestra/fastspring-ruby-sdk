# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Webhooks
    module Types
      class UpdateKeySecretWebhooksResponse < Internal::Types::Model
        field :url, -> { String }, optional: true, nullable: false

        field :action, -> { String }, optional: true, nullable: false

        field :result, -> { String }, optional: true, nullable: false
      end
    end
  end
end
