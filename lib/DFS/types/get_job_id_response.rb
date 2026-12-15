# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetJobIDResponse < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :status, -> { String }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :created, -> { String }, optional: true, nullable: false

      field :complete_date, -> { String }, optional: true, nullable: false, api_name: "completeDate"

      field :download_url, -> { String }, optional: true, nullable: false, api_name: "downloadUrl"

      field :notification_emails, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "notificationEmails"
    end
  end
end
