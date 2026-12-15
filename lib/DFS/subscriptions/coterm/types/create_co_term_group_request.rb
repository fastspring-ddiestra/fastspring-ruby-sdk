# frozen_string_literal: true

module DFS
  module Subscriptions
    module Coterm
      module Types
        class CreateCoTermGroupRequest < Internal::Types::Model
          field :account_id, -> { String }, optional: false, nullable: false, api_name: "accountId"

          field :co_term_group, -> { DFS::Subscriptions::Coterm::Types::CreateCoTermGroupRequestCoTermGroup }, optional: false, nullable: false, api_name: "coTermGroup"
        end
      end
    end
  end
end
