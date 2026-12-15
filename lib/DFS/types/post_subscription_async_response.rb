# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostSubscriptionAsyncResponse < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :status, -> { String }, optional: true, nullable: false

      field :request, -> { DFS::Types::PostSubscriptionAsyncResponseRequest }, optional: true, nullable: false
    end
  end
end
