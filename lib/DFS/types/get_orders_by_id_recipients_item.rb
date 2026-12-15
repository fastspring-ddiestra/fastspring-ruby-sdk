# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetOrdersByIDRecipientsItem < Internal::Types::Model
      field :recipient, -> { DFS::Types::GetOrdersByIDRecipient }, optional: true, nullable: false
    end
  end
end
