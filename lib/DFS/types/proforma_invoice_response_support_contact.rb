# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Support contact details.
    class ProformaInvoiceResponseSupportContact < Internal::Types::Model
      field :name, -> { String }, optional: true, nullable: false

      field :email, -> { String }, optional: true, nullable: false

      field :url, -> { String }, optional: true, nullable: false
    end
  end
end
