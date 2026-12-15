# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Subscriptions
    module Coterm
      module Types
        module UpdateCoTermGroupRequestAction
          extend DFS::Internal::Types::Enum

          ADD = "ADD"
          REMOVE = "REMOVE"
        end
      end
    end
  end
end
