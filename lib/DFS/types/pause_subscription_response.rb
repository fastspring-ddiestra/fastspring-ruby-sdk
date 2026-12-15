# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Detailed subscription information.
    class PauseSubscriptionResponse < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :quote, -> { String }, optional: true, nullable: true

      field :subscription, -> { String }, optional: true, nullable: false

      field :active, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :state, -> { String }, optional: true, nullable: false

      field :is_subscription_eligible_for_pause_by_buyer, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isSubscriptionEligibleForPauseByBuyer"

      field :is_pause_scheduled, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isPauseScheduled"

      field :changed, -> { Integer }, optional: true, nullable: false

      field :changed_value, -> { Integer }, optional: true, nullable: false, api_name: "changedValue"

      field :changed_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "changedInSeconds"

      field :changed_display, -> { String }, optional: true, nullable: false, api_name: "changedDisplay"

      field :changed_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "changedDisplayISO8601"

      field :changed_display_email_enhancements, -> { String }, optional: true, nullable: false, api_name: "changedDisplayEmailEnhancements"

      field :changed_display_email_enhancements_with_time, -> { String }, optional: true, nullable: false, api_name: "changedDisplayEmailEnhancementsWithTime"

      field :live, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :currency, -> { String }, optional: true, nullable: false

      field :account, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :sku, -> { String }, optional: true, nullable: true

      field :display, -> { String }, optional: true, nullable: false

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :adhoc, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :auto_renew, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "autoRenew"

      field :price, -> { Float }, optional: true, nullable: false

      field :price_display, -> { String }, optional: true, nullable: false, api_name: "priceDisplay"

      field :price_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "priceInPayoutCurrency"

      field :price_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "priceInPayoutCurrencyDisplay"

      field :discount, -> { Float }, optional: true, nullable: false

      field :discount_display, -> { String }, optional: true, nullable: false, api_name: "discountDisplay"

      field :discount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "discountInPayoutCurrency"

      field :discount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "discountInPayoutCurrencyDisplay"

      field :subtotal, -> { Float }, optional: true, nullable: false

      field :subtotal_display, -> { String }, optional: true, nullable: false, api_name: "subtotalDisplay"

      field :subtotal_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrency"

      field :subtotal_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrencyDisplay"

      field :next_, -> { Integer }, optional: true, nullable: false, api_name: "next"

      field :next_value, -> { Integer }, optional: true, nullable: false, api_name: "nextValue"

      field :next_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "nextInSeconds"

      field :next_display, -> { String }, optional: true, nullable: false, api_name: "nextDisplay"

      field :next_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "nextDisplayISO8601"

      field :end_, -> { String }, optional: true, nullable: true, api_name: "end"

      field :end_value, -> { String }, optional: true, nullable: true, api_name: "endValue"

      field :end_in_seconds, -> { Integer }, optional: true, nullable: true, api_name: "endInSeconds"

      field :end_display, -> { String }, optional: true, nullable: true, api_name: "endDisplay"

      field :end_display_iso8601, -> { String }, optional: true, nullable: true, api_name: "endDisplayISO8601"

      field :canceled_date, -> { String }, optional: true, nullable: true, api_name: "canceledDate"

      field :canceled_date_value, -> { String }, optional: true, nullable: true, api_name: "canceledDateValue"

      field :canceled_date_in_seconds, -> { Integer }, optional: true, nullable: true, api_name: "canceledDateInSeconds"

      field :canceled_date_display, -> { String }, optional: true, nullable: true, api_name: "canceledDateDisplay"

      field :canceled_date_display_iso8601, -> { String }, optional: true, nullable: true, api_name: "canceledDateDisplayISO8601"

      field :deactivation_date, -> { String }, optional: true, nullable: true, api_name: "deactivationDate"

      field :deactivation_date_value, -> { String }, optional: true, nullable: true, api_name: "deactivationDateValue"

      field :deactivation_date_in_seconds, -> { Integer }, optional: true, nullable: true, api_name: "deactivationDateInSeconds"

      field :deactivation_date_display, -> { String }, optional: true, nullable: true, api_name: "deactivationDateDisplay"

      field :deactivation_date_display_iso8601, -> { String }, optional: true, nullable: true, api_name: "deactivationDateDisplayISO8601"

      field :sequence, -> { Integer }, optional: true, nullable: false

      field :periods, -> { String }, optional: true, nullable: true

      field :remaining_periods, -> { String }, optional: true, nullable: true, api_name: "remainingPeriods"

      field :begin_, -> { Integer }, optional: true, nullable: false, api_name: "begin"

      field :begin_value, -> { Integer }, optional: true, nullable: false, api_name: "beginValue"

      field :begin_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "beginInSeconds"

      field :begin_display, -> { String }, optional: true, nullable: false, api_name: "beginDisplay"

      field :begin_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "beginDisplayISO8601"

      field :begin_display_email_enhancements, -> { String }, optional: true, nullable: false, api_name: "beginDisplayEmailEnhancements"

      field :begin_display_email_enhancements_with_time, -> { String }, optional: true, nullable: false, api_name: "beginDisplayEmailEnhancementsWithTime"

      field :next_display_email_enhancements, -> { String }, optional: true, nullable: false, api_name: "nextDisplayEmailEnhancements"

      field :next_display_email_enhancements_with_time, -> { String }, optional: true, nullable: false, api_name: "nextDisplayEmailEnhancementsWithTime"

      field :interval_unit, -> { String }, optional: true, nullable: false, api_name: "intervalUnit"

      field :interval_unit_abbreviation, -> { String }, optional: true, nullable: false, api_name: "intervalUnitAbbreviation"

      field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"

      field :interval_length_gt_one, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "intervalLengthGtOne"

      field :next_charge_currency, -> { String }, optional: true, nullable: false, api_name: "nextChargeCurrency"

      field :next_charge_date, -> { Integer }, optional: true, nullable: false, api_name: "nextChargeDate"

      field :next_charge_date_value, -> { Integer }, optional: true, nullable: false, api_name: "nextChargeDateValue"

      field :next_charge_date_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "nextChargeDateInSeconds"

      field :next_charge_date_display, -> { String }, optional: true, nullable: false, api_name: "nextChargeDateDisplay"

      field :next_charge_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "nextChargeDateDisplayISO8601"

      field :next_charge_pre_tax, -> { Float }, optional: true, nullable: false, api_name: "nextChargePreTax"

      field :next_charge_pre_tax_display, -> { String }, optional: true, nullable: false, api_name: "nextChargePreTaxDisplay"

      field :next_charge_pre_tax_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "nextChargePreTaxInPayoutCurrency"

      field :next_charge_pre_tax_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "nextChargePreTaxInPayoutCurrencyDisplay"

      field :next_charge_total, -> { Float }, optional: true, nullable: false, api_name: "nextChargeTotal"

      field :next_charge_total_display, -> { String }, optional: true, nullable: false, api_name: "nextChargeTotalDisplay"

      field :next_charge_total_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "nextChargeTotalInPayoutCurrency"

      field :next_charge_total_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "nextChargeTotalInPayoutCurrencyDisplay"

      field :next_notification_type, -> { String }, optional: true, nullable: false, api_name: "nextNotificationType"

      field :next_notification_date, -> { Integer }, optional: true, nullable: false, api_name: "nextNotificationDate"

      field :next_notification_date_value, -> { Integer }, optional: true, nullable: false, api_name: "nextNotificationDateValue"

      field :next_notification_date_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "nextNotificationDateInSeconds"

      field :next_notification_date_display, -> { String }, optional: true, nullable: false, api_name: "nextNotificationDateDisplay"

      field :next_notification_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "nextNotificationDateDisplayISO8601"

      field :payment_reminder, -> { DFS::Types::PauseSubscriptionResponsePaymentReminder }, optional: true, nullable: false, api_name: "paymentReminder"

      field :payment_overdue, -> { DFS::Types::PauseSubscriptionResponsePaymentOverdue }, optional: true, nullable: false, api_name: "paymentOverdue"

      field :cancellation_setting, -> { DFS::Types::PauseSubscriptionResponseCancellationSetting }, optional: true, nullable: false, api_name: "cancellationSetting"

      field :pause_date, -> { Integer }, optional: true, nullable: false, api_name: "pauseDate"

      field :pause_date_value, -> { Integer }, optional: true, nullable: false, api_name: "pauseDateValue"

      field :pause_date_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "pauseDateInSeconds"

      field :pause_date_display, -> { String }, optional: true, nullable: false, api_name: "pauseDateDisplay"

      field :pause_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "pauseDateDisplayISO8601"

      field :resume_date, -> { Integer }, optional: true, nullable: false, api_name: "resumeDate"

      field :resume_date_value, -> { Integer }, optional: true, nullable: false, api_name: "resumeDateValue"

      field :resume_date_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "resumeDateInSeconds"

      field :resume_date_display, -> { String }, optional: true, nullable: false, api_name: "resumeDateDisplay"

      field :resume_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "resumeDateDisplayISO8601"

      field :fulfillments, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

      field :instructions, -> { Internal::Types::Array[DFS::Types::PauseSubscriptionResponseInstructionsItem] }, optional: true, nullable: false

      field :initial_order_id, -> { String }, optional: true, nullable: false, api_name: "initialOrderId"

      field :initial_order_reference, -> { String }, optional: true, nullable: false, api_name: "initialOrderReference"

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false
    end
  end
end
