# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Organization data associated with a contact.
    class Organization < Internal::Types::Model
      field :organization_id, -> { String }, optional: true, nullable: false, api_name: "organizationId"

      field :organization_name, -> { String }, optional: true, nullable: false, api_name: "organizationName"

      field :organization_type, -> { String }, optional: true, nullable: false, api_name: "organizationType"

      field :organization_reference, -> { String }, optional: true, nullable: false, api_name: "organizationReference"
    end
  end
end
