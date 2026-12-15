# frozen_string_literal: true

module DFS
  module Data
    module V1
      module Jobs
        module Types
          class RetrieveJobsRequest < Internal::Types::Model
            field :job_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end
