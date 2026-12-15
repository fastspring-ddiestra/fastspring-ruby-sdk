# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # An account. `action` and `result` are only returned by Retrieve an account, not for the account objects in List
    # all accounts.
    class GetOneAccount < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :account, -> { String }, optional: false, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :contact, -> { DFS::Types::GetOneAccountContact }, optional: true, nullable: false

      field :address, -> { DFS::Types::GetOneAccountAddress }, optional: true, nullable: false

      field :language, -> { String }, optional: true, nullable: false

      field :country, -> { String }, optional: true, nullable: false

      field :lookup, -> { DFS::Types::GetOneAccountLookup }, optional: true, nullable: false

      field :url, -> { String }, optional: true, nullable: false

      field :payment, -> { DFS::Types::GetOneAccountPayment }, optional: true, nullable: false

      field :orders, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :subscriptions, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :charges, -> { Internal::Types::Array[DFS::Types::RetrieveCharges] }, optional: true, nullable: false

      field :subscribed, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :tax_exemption_data, -> { String }, optional: true, nullable: false, api_name: "taxExemptionData"
    end
  end
end
