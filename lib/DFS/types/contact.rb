# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Contact details used in invoice communication and processing.
    class Contact < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :email, -> { String }, optional: true, nullable: false

      field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

      field :last_name, -> { String }, optional: true, nullable: false, api_name: "lastName"

      field :full_name, -> { String }, optional: true, nullable: false, api_name: "fullName"

      field :company_name, -> { String }, optional: true, nullable: false, api_name: "companyName"

      field :phone_number, -> { String }, optional: true, nullable: false, api_name: "phoneNumber"

      field :website, -> { String }, optional: true, nullable: false

      field :contact_type, -> { String }, optional: true, nullable: false, api_name: "contactType"

      field :contact_service_id, -> { String }, optional: true, nullable: false, api_name: "contactServiceId"

      field :contact_organization_id, -> { String }, optional: true, nullable: false, api_name: "contactOrganizationId"
    end
  end
end
