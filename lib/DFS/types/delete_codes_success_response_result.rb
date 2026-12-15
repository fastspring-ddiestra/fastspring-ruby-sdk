# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module DeleteCodesSuccessResponseResult
      extend DFS::Internal::Types::Enum

      SUCCESS = "success"
      ERROR = "error"
    end
  end
end
