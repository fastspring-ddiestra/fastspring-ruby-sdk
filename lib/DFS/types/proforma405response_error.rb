# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class Proforma405ResponseError < Internal::Types::Model
      field :subscriptions_proforma_invoice, -> { String }, optional: true, nullable: false, api_name: "subscriptions.proforma.invoice"
    end
  end
end
