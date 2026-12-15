# frozen_string_literal: true

module DFS
  module Data
    module V1
      module Downloads
        module Types
          class RetrieveDownloadsRequest < Internal::Types::Model
            field :job_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end
