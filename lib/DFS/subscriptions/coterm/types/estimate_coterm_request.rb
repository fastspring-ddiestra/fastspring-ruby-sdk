# frozen_string_literal: true

module DFS
  module Subscriptions
    module Coterm
      module Types
        class EstimateCotermRequest < Internal::Types::Model
          field :coterm_group_id, -> { String }, optional: false, nullable: false, api_name: "cotermGroupId"
        end
      end
    end
  end
end
