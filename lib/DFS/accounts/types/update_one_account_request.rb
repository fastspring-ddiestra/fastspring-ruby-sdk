# frozen_string_literal: true

module DFS
  module Accounts
    module Types
      class UpdateOneAccountRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: false, nullable: false

        field :contact, -> { DFS::Accounts::Types::UpdateOneAccountRequestContact }, optional: true, nullable: false

        field :language, -> { String }, optional: true, nullable: false

        field :country, -> { String }, optional: true, nullable: false

        field :lookup, -> { DFS::Accounts::Types::UpdateOneAccountRequestLookup }, optional: true, nullable: false

        field :address, -> { DFS::Accounts::Types::UpdateOneAccountRequestAddress }, optional: true, nullable: false

        field :tax_exemption_data, -> { String }, optional: true, nullable: false, api_name: "taxExemptionData"
      end
    end
  end
end
