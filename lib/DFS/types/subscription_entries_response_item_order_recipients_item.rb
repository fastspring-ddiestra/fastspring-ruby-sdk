# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class SubscriptionEntriesResponseItemOrderRecipientsItem < Internal::Types::Model
      field :recipient, -> { DFS::Types::SubscriptionEntriesResponseRecipient }, optional: true, nullable: false
    end
  end
end
