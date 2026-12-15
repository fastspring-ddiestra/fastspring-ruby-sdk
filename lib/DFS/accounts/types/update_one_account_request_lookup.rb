# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Accounts
    module Types
      class UpdateOneAccountRequestLookup < Internal::Types::Model
        field :custom, -> { String }, optional: true, nullable: false
      end
    end
  end
end
