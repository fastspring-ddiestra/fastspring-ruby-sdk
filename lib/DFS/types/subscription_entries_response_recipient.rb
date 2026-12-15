# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Recipient details.
    class SubscriptionEntriesResponseRecipient < Internal::Types::Model
      field :first, -> { String }, optional: true, nullable: false

      field :last, -> { String }, optional: true, nullable: false

      field :email, -> { String }, optional: true, nullable: false

      field :company, -> { String }, optional: true, nullable: true

      field :phone, -> { String }, optional: true, nullable: false

      field :subscribed, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :account, -> { String }, optional: true, nullable: false

      field :address, -> { DFS::Types::SubscriptionEntriesResponseRecipientAddress }, optional: true, nullable: false
    end
  end
end
