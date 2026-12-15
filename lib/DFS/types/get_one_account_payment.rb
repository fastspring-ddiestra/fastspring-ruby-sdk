# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetOneAccountPayment < Internal::Types::Model
      field :methods, -> { Integer }, optional: true, nullable: false

      field :active, -> { Integer }, optional: true, nullable: false
    end
  end
end
