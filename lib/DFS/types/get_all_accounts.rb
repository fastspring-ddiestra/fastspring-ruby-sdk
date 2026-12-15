# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetAllAccounts < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :page, -> { Integer }, optional: true, nullable: false

      field :limit, -> { Integer }, optional: true, nullable: false

      field :next_page, -> { Integer }, optional: true, nullable: false, api_name: "nextPage"

      field :total, -> { Integer }, optional: true, nullable: false

      field :accounts, -> { Internal::Types::Array[DFS::Types::GetAllAccountsAccountsItem] }, optional: true, nullable: false
    end
  end
end
