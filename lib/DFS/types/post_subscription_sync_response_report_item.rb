# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostSubscriptionSyncResponseReportItem < Internal::Types::Model
      field :arr, -> { Float }, optional: true, nullable: false

      field :subscriptions, -> { Float }, optional: true, nullable: false

      field :subscriber_loss, -> { Float }, optional: true, nullable: false

      field :customer_churn, -> { Float }, optional: true, nullable: false

      field :subscribers, -> { Float }, optional: true, nullable: false

      field :mrr_growth_rate, -> { Float }, optional: true, nullable: false

      field :new_subscribers, -> { Float }, optional: true, nullable: false

      field :average_mrr, -> { Float }, optional: true, nullable: false

      field :mrr, -> { Float }, optional: true, nullable: false

      field :product_name, -> { String }, optional: true, nullable: false

      field :occurred_date, -> { String }, optional: true, nullable: false

      field :cancellations, -> { Integer }, optional: true, nullable: false

      field :revenue_churn, -> { Float }, optional: true, nullable: false

      field :lifetime_value, -> { Float }, optional: true, nullable: false

      field :mrr_decrease, -> { Float }, optional: true, nullable: false

      field :mrr_increase, -> { Float }, optional: true, nullable: false

      field :site_id, -> { String }, optional: true, nullable: false

      field :country_name, -> { String }, optional: true, nullable: false

      field :activations, -> { Float }, optional: true, nullable: false
    end
  end
end
