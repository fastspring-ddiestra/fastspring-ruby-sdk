# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module CancelReasonName
      extend DFS::Internal::Types::Enum

      COST = "cost"
      NEED = "need"
      USABILITY = "usability"
      SUPPORT = "support"
      INTEGRATION = "integration"
      ALTERNATIVE = "alternative"
      OTHER = "other"
    end
  end
end
