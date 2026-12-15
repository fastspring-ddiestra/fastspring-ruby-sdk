# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Applicability
      extend DFS::Internal::Types::Enum

      ALWAYS = "ALWAYS"
      BASE = "BASE"
      CONFIGURATION = "CONFIGURATION"
      REBILL_ONLY = "REBILL_ONLY"
      NON_REBILL_ONLY = "NON_REBILL_ONLY"
    end
  end
end
