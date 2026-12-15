# frozen_string_literal: true

module DFS
  module Internal
    module Types
      module Unknown
        include DFS::Internal::Types::Type

        def coerce(value)
          value
        end
      end
    end
  end
end
