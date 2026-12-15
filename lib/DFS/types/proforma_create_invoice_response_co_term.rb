# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Co-term data if applicable.
    class ProformaCreateInvoiceResponseCoTerm < Internal::Types::Model
      field :account, -> { String }, optional: true, nullable: false

      field :co_term_group_id, -> { String }, optional: true, nullable: false, api_name: "coTermGroupId"
    end
  end
end
