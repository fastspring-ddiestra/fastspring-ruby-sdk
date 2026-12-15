# frozen_string_literal: true

module DFS
  module Orders
    module Types
      class ListOrdersRequest < Internal::Types::Model
        field :begin_, -> { String }, optional: true, nullable: false, api_name: "begin"

        field :days, -> { Integer }, optional: true, nullable: false

        field :end_, -> { String }, optional: true, nullable: false, api_name: "end"

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page, -> { Integer }, optional: true, nullable: false

        field :products, -> { String }, optional: true, nullable: false

        field :rebill, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :returns, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :scope, -> { DFS::Orders::Types::ListOrdersRequestScope }, optional: true, nullable: false

        field :status, -> { DFS::Orders::Types::ListOrdersRequestStatus }, optional: true, nullable: false
      end
    end
  end
end
