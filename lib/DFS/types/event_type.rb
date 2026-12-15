# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module EventType
      extend DFS::Internal::Types::Enum

      ACCOUNT_CREATED = "account.created"
      ACCOUNT_UPDATED = "account.updated"
      FULFILLMENT_CREATED = "fulfillment.created"
      MAILING_LIST_ENTRY_UPDATED = "mailingListEntry.updated"
      ORDER_APPROVAL_PENDING = "order.approval.pending"
      ORDER_CANCELED = "order.canceled"
      ORDER_CHARGE_COMPLETED = "order.charge.completed"
      ORDER_COMPLETED = "order.completed"
      ORDER_FAILED = "order.failed"
      ORDER_PAYMENT_PENDING = "order.payment.pending"
      ORDER_REFERENCE_CREATED = "order.reference.created"
      PAYOUT_ENTRY_CREATED = "payoutEntry.created"
      RETURN_CREATED = "return.created"
      SUBSCRIPTION_ACTIVATED = "subscription.activated"
      SUBSCRIPTION_CANCELED = "subscription.canceled"
      SUBSCRIPTION_CHARGE_COMPLETED = "subscription.charge.completed"
      SUBSCRIPTION_CHARGE_FAILED = "subscription.charge.failed"
      SUBSCRIPTION_DEACTIVATED = "subscription.deactivated"
      SUBSCRIPTION_PAYMENT_OVERDUE = "subscription.payment.overdue"
      SUBSCRIPTION_PAYMENT_REMINDER = "subscription.payment.reminder"
      SUBSCRIPTION_TRIAL_REMINDER = "subscription.trial.reminder"
      SUBSCRIPTION_UPDATED = "subscription.updated"
      SUBSCRIPTION_UNCANCELED = "subscription.uncanceled"
      SUBSCRIPTION_PAUSED = "subscription.paused"
      SUBSCRIPTION_RESUMED = "subscription.resumed"
      TAX_ID_VALIDATION_COMPLETED = "taxId.validation.completed"
      INVOICE_CREATED = "invoice.created"
      INVOICE_STATUS_CHANGED = "invoice.statusChanged"
      QUOTE_CREATED = "quote.created"
      QUOTE_COMPLETED = "quote.completed"
      QUOTE_CANCELED = "quote.canceled"
      QUOTE_EXPIRED = "quote.expired"
      QUOTE_STATUS_CHANGED = "quote.statusChanged"
      QUOTE_UPDATED = "quote.updated"
    end
  end
end
