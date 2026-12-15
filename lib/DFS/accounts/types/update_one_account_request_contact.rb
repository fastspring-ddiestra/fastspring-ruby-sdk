# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Accounts
    module Types
      class UpdateOneAccountRequestContact < Internal::Types::Model
        field :first, -> { String }, optional: true, nullable: false

        field :last, -> { String }, optional: true, nullable: false

        field :email, -> { String }, optional: false, nullable: false

        field :company, -> { String }, optional: true, nullable: false

        field :phone, -> { String }, optional: true, nullable: false
      end
    end
  end
end
