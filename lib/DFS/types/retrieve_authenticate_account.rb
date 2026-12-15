# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class RetrieveAuthenticateAccount < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :account, -> { String }, optional: true, nullable: false

      field :expires, -> { String }, optional: true, nullable: false

      field :url, -> { String }, optional: true, nullable: false
    end
  end
end
