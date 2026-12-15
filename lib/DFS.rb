# frozen_string_literal: true

require "json"
require "net/http"
require "securerandom"
require "time"
require "base64"

require_relative "DFS/version"
require_relative "DFS/internal/json/serializable"
require_relative "DFS/internal/types/type"
require_relative "DFS/internal/types/utils"
require_relative "DFS/internal/types/union"
require_relative "DFS/internal/errors/constraint_error"
require_relative "DFS/internal/errors/type_error"
require_relative "DFS/internal/http/base_request"
require_relative "DFS/internal/json/request"
require_relative "DFS/internal/http/raw_client"
require_relative "DFS/internal/multipart/multipart_encoder"
require_relative "DFS/internal/multipart/multipart_form_data_part"
require_relative "DFS/internal/multipart/multipart_form_data"
require_relative "DFS/internal/multipart/multipart_request"
require_relative "DFS/internal/types/model/field"
require_relative "DFS/internal/types/model"
require_relative "DFS/internal/types/array"
require_relative "DFS/internal/types/boolean"
require_relative "DFS/internal/types/enum"
require_relative "DFS/internal/types/hash"
require_relative "DFS/internal/types/unknown"
require_relative "DFS/errors/api_error"
require_relative "DFS/errors/response_error"
require_relative "DFS/errors/client_error"
require_relative "DFS/errors/redirect_error"
require_relative "DFS/errors/server_error"
require_relative "DFS/errors/timeout_error"
require_relative "DFS/internal/iterators/item_iterator"
require_relative "DFS/internal/iterators/cursor_item_iterator"
require_relative "DFS/internal/iterators/offset_item_iterator"
require_relative "DFS/internal/iterators/cursor_page_iterator"
require_relative "DFS/internal/iterators/offset_page_iterator"
require_relative "DFS/errors/connection_error"
require_relative "DFS/client"
require_relative "DFS/accounts/client"
require_relative "DFS/accounts/types/list_accounts_request"
require_relative "DFS/accounts/types/create_one_account_request"
require_relative "DFS/accounts/types/retrieve_accounts_request"
require_relative "DFS/accounts/types/update_one_account_request"
require_relative "DFS/accounts/types/retrieve_authenticate_accounts_request"
require_relative "DFS/coupons/client"
require_relative "DFS/coupons/types/coupon_request"
require_relative "DFS/coupons/types/retrieve_coupons_request"
require_relative "DFS/coupons/types/add_codes_request"
require_relative "DFS/coupons/types/delete_coupons_request"
require_relative "DFS/events/client"
require_relative "DFS/events/types/list_processed_events_request"
require_relative "DFS/events/types/list_unprocessed_events_request"
require_relative "DFS/events/types/updateasingleevent_request"
require_relative "DFS/invoices/client"
require_relative "DFS/invoices/types/invoice_request"
require_relative "DFS/invoices/types/retrieve_invoices_request"
require_relative "DFS/orders/client"
require_relative "DFS/orders/types/list_orders_request"
require_relative "DFS/orders/types/update_order_tags_request"
require_relative "DFS/orders/types/retrieve_orders_request"
require_relative "DFS/products/client"
require_relative "DFS/products/types/createoneormorenewproducts_request"
require_relative "DFS/products/types/retrieve_products_request"
require_relative "DFS/products/types/delete_products_request"
require_relative "DFS/products/types/tax_request"
require_relative "DFS/quotes/client"
require_relative "DFS/quotes/types/list_quotes_request"
require_relative "DFS/quotes/types/create_quote_request"
require_relative "DFS/quotes/types/retrieve_quotes_request"
require_relative "DFS/quotes/types/update_quote_request"
require_relative "DFS/quotes/types/cancel_quotes_request"
require_relative "DFS/returns/client"
require_relative "DFS/returns/types/post_returns_request"
require_relative "DFS/returns/types/retrieve_returns_request"
require_relative "DFS/subscriptions/client"
require_relative "DFS/subscriptions/types/list_subscriptions_request"
require_relative "DFS/subscriptions/types/update_subscriptions_request"
require_relative "DFS/subscriptions/types/estimate_subscriptions_request"
require_relative "DFS/subscriptions/types/transfer_subscriptions_request"
require_relative "DFS/subscriptions/types/retrieve_subscriptions_request"
require_relative "DFS/subscriptions/types/cancel_subscriptions_request"
require_relative "DFS/subscriptions/types/list_entries_subscriptions_request"
require_relative "DFS/subscriptions/types/charge_subscription_request"
require_relative "DFS/subscriptions/types/pause_subscription_request"
require_relative "DFS/subscriptions/types/resume_subscriptions_request"
require_relative "DFS/subscriptions/types/convert_subscriptions_request"
require_relative "DFS/subscriptions/types/list_history_subscriptions_request"
require_relative "DFS/webhooks/client"
require_relative "DFS/webhooks/types/update_key_secret_webhooks_request"
require_relative "DFS/coupons/codes/client"
require_relative "DFS/coupons/codes/types/list_codes_request"
require_relative "DFS/coupons/codes/types/delete_codes_request"
require_relative "DFS/data/client"
require_relative "DFS/data/v1/client"
require_relative "DFS/data/v1/types/generate_subscription_report_request"
require_relative "DFS/data/v1/types/generate_revenue_report_request"
require_relative "DFS/data/v1/jobs/client"
require_relative "DFS/data/v1/jobs/types/retrieve_jobs_request"
require_relative "DFS/data/v1/util/client"
require_relative "DFS/data/v1/downloads/client"
require_relative "DFS/data/v1/downloads/types/retrieve_downloads_request"
require_relative "DFS/products/offers/client"
require_relative "DFS/products/offers/types/retrieve_offers_request"
require_relative "DFS/products/offers/types/createorupdate_product_offers_request"
require_relative "DFS/products/price/client"
require_relative "DFS/products/price/types/list_price_request"
require_relative "DFS/products/price/types/retrieve_price_request"
require_relative "DFS/subscriptions/coterm/client"
require_relative "DFS/subscriptions/coterm/types/create_co_term_group_request"
require_relative "DFS/subscriptions/coterm/types/retrieve_coterm_request"
require_relative "DFS/subscriptions/coterm/types/update_co_term_group_request"
require_relative "DFS/subscriptions/coterm/types/delete_coterm_request"
require_relative "DFS/subscriptions/coterm/types/estimate_coterm_request"
require_relative "DFS/subscriptions/coterm/types/execute_coterm_request"
require_relative "DFS/subscriptions/proforma_invoice/client"
require_relative "DFS/subscriptions/proforma_invoice/types/create_proforma_invoice_request"
require_relative "DFS/subscriptions/proforma_invoice/types/retrieve_proforma_invoice_request"
require_relative "DFS/subscriptions/cancel_survey/client"
require_relative "DFS/subscriptions/cancel_survey/types/retrieve_cancel_survey_request"
require_relative "DFS/subscriptions/cancel_survey/response/client"
require_relative "DFS/subscriptions/cancel_survey/response/types/create_response_request"
require_relative "DFS/subscriptions/cancel_survey/response/types/query_response_request"
require_relative "DFS/environment"

module DFS
  module Accounts
    module Types
      autoload :ListAccountsRequestSubscriptions, ::File.join(__dir__, "DFS/accounts/types/list_accounts_request_subscriptions")
      autoload :CreateOneAccountRequestContact, ::File.join(__dir__, "DFS/accounts/types/create_one_account_request_contact")
      autoload :CreateOneAccountRequestLookup, ::File.join(__dir__, "DFS/accounts/types/create_one_account_request_lookup")
      autoload :UpdateOneAccountRequestContact, ::File.join(__dir__, "DFS/accounts/types/update_one_account_request_contact")
      autoload :UpdateOneAccountRequestLookup, ::File.join(__dir__, "DFS/accounts/types/update_one_account_request_lookup")
      autoload :UpdateOneAccountRequestAddress, ::File.join(__dir__, "DFS/accounts/types/update_one_account_request_address")
    end
  end

  module Coupons
    module Types
      autoload :ListCouponsResponse, ::File.join(__dir__, "DFS/coupons/types/list_coupons_response")
      autoload :CouponRequestReason, ::File.join(__dir__, "DFS/coupons/types/coupon_request_reason")
      autoload :CreateCouponsResponse, ::File.join(__dir__, "DFS/coupons/types/create_coupons_response")
    end
  end

  module Types
    autoload :UpsertSuccessResponseAction, ::File.join(__dir__, "DFS/types/upsert_success_response_action")
    autoload :UpsertSuccessResponse, ::File.join(__dir__, "DFS/types/upsert_success_response")
    autoload :CouponErrorResponseResult, ::File.join(__dir__, "DFS/types/coupon_error_response_result")
    autoload :CouponErrorResponse, ::File.join(__dir__, "DFS/types/coupon_error_response")
    autoload :DiscountSubscriptionType, ::File.join(__dir__, "DFS/types/discount_subscription_type")
    autoload :DiscountSubscription, ::File.join(__dir__, "DFS/types/discount_subscription")
    autoload :PostSubscriptionSyncResponseReportItem, ::File.join(__dir__, "DFS/types/post_subscription_sync_response_report_item")
    autoload :PostSubscriptionSyncResponseRequestFilter, ::File.join(__dir__, "DFS/types/post_subscription_sync_response_request_filter")
    autoload :PostSubscriptionSyncResponseRequest, ::File.join(__dir__, "DFS/types/post_subscription_sync_response_request")
    autoload :PostSubscriptionSyncResponse, ::File.join(__dir__, "DFS/types/post_subscription_sync_response")
    autoload :PostSubscriptionAsyncResponseRequestFilter, ::File.join(__dir__, "DFS/types/post_subscription_async_response_request_filter")
    autoload :PostSubscriptionAsyncResponseRequest, ::File.join(__dir__, "DFS/types/post_subscription_async_response_request")
    autoload :PostSubscriptionAsyncResponse, ::File.join(__dir__, "DFS/types/post_subscription_async_response")
    autoload :PostRevenueSyncResponseReportItem, ::File.join(__dir__, "DFS/types/post_revenue_sync_response_report_item")
    autoload :PostRevenueSyncResponseRequestFilter, ::File.join(__dir__, "DFS/types/post_revenue_sync_response_request_filter")
    autoload :PostRevenueSyncResponseRequest, ::File.join(__dir__, "DFS/types/post_revenue_sync_response_request")
    autoload :PostRevenueSyncResponse, ::File.join(__dir__, "DFS/types/post_revenue_sync_response")
    autoload :PostRevenueAsyncResponseRequestFilter, ::File.join(__dir__, "DFS/types/post_revenue_async_response_request_filter")
    autoload :PostRevenueAsyncResponseRequest, ::File.join(__dir__, "DFS/types/post_revenue_async_response_request")
    autoload :PostRevenueAsyncResponse, ::File.join(__dir__, "DFS/types/post_revenue_async_response")
    autoload :BadRequestErrorBodyError, ::File.join(__dir__, "DFS/types/bad_request_error_body_error")
    autoload :BadRequestErrorBody, ::File.join(__dir__, "DFS/types/bad_request_error_body")
    autoload :CreateOneAccountResponse, ::File.join(__dir__, "DFS/types/create_one_account_response")
    autoload :RetrieveUpdateAccountResponse, ::File.join(__dir__, "DFS/types/retrieve_update_account_response")
    autoload :UpdateOneAccountResponse, ::File.join(__dir__, "DFS/types/update_one_account_response")
    autoload :GetOneAccountContact, ::File.join(__dir__, "DFS/types/get_one_account_contact")
    autoload :GetOneAccountAddress, ::File.join(__dir__, "DFS/types/get_one_account_address")
    autoload :GetOneAccountLookup, ::File.join(__dir__, "DFS/types/get_one_account_lookup")
    autoload :GetOneAccountPayment, ::File.join(__dir__, "DFS/types/get_one_account_payment")
    autoload :RetrieveChargesStatus, ::File.join(__dir__, "DFS/types/retrieve_charges_status")
    autoload :RetrieveCharges, ::File.join(__dir__, "DFS/types/retrieve_charges")
    autoload :GetOneAccount, ::File.join(__dir__, "DFS/types/get_one_account")
    autoload :GetAllAccountsAccountsItem, ::File.join(__dir__, "DFS/types/get_all_accounts_accounts_item")
    autoload :GetAllAccounts, ::File.join(__dir__, "DFS/types/get_all_accounts")
    autoload :RetrieveAuthenticateAccount, ::File.join(__dir__, "DFS/types/retrieve_authenticate_account")
    autoload :AuthenticateAccount, ::File.join(__dir__, "DFS/types/authenticate_account")
    autoload :GetOneAccountError400Error, ::File.join(__dir__, "DFS/types/get_one_account_error400error")
    autoload :GetOneAccountError400, ::File.join(__dir__, "DFS/types/get_one_account_error400")
    autoload :AuthenticateAccountError400Error, ::File.join(__dir__, "DFS/types/authenticate_account_error400error")
    autoload :AuthenticateAccountError400, ::File.join(__dir__, "DFS/types/authenticate_account_error400")
    autoload :AuthenticateAccountError, ::File.join(__dir__, "DFS/types/authenticate_account_error")
    autoload :ErrorResponse, ::File.join(__dir__, "DFS/types/error_response")
    autoload :ResourceErrorResponseResult, ::File.join(__dir__, "DFS/types/resource_error_response_result")
    autoload :ResourceErrorResponse, ::File.join(__dir__, "DFS/types/resource_error_response")
    autoload :DiscountConfigType, ::File.join(__dir__, "DFS/types/discount_config_type")
    autoload :DiscountConfigAmount, ::File.join(__dir__, "DFS/types/discount_config_amount")
    autoload :DiscountConfig, ::File.join(__dir__, "DFS/types/discount_config")
    autoload :MultiDiscountTierType, ::File.join(__dir__, "DFS/types/multi_discount_tier_type")
    autoload :MultiDiscountTierAmount, ::File.join(__dir__, "DFS/types/multi_discount_tier_amount")
    autoload :MultiDiscountTier, ::File.join(__dir__, "DFS/types/multi_discount_tier")
    autoload :Availability, ::File.join(__dir__, "DFS/types/availability")
    autoload :CouponResponseAvailable, ::File.join(__dir__, "DFS/types/coupon_response_available")
    autoload :MultiDiscountInfo, ::File.join(__dir__, "DFS/types/multi_discount_info")
    autoload :DiscountResponseConfig, ::File.join(__dir__, "DFS/types/discount_response_config")
    autoload :CouponResponse, ::File.join(__dir__, "DFS/types/coupon_response")
    autoload :DeleteCouponSuccessResponseResult, ::File.join(__dir__, "DFS/types/delete_coupon_success_response_result")
    autoload :DeleteCouponSuccessResponse, ::File.join(__dir__, "DFS/types/delete_coupon_success_response")
    autoload :AddCodesSuccessResponseResult, ::File.join(__dir__, "DFS/types/add_codes_success_response_result")
    autoload :AddCodesSuccessResponse, ::File.join(__dir__, "DFS/types/add_codes_success_response")
    autoload :CouponCodesResponse, ::File.join(__dir__, "DFS/types/coupon_codes_response")
    autoload :DeleteCodesSuccessResponseResult, ::File.join(__dir__, "DFS/types/delete_codes_success_response_result")
    autoload :DeleteCodesSuccessResponse, ::File.join(__dir__, "DFS/types/delete_codes_success_response")
    autoload :DeserializationErrorResponse, ::File.join(__dir__, "DFS/types/deserialization_error_response")
    autoload :ErrorResponseV2, ::File.join(__dir__, "DFS/types/error_response_v2")
    autoload :PostSubscriptionResponseBadErrorsItem, ::File.join(__dir__, "DFS/types/post_subscription_response_bad_errors_item")
    autoload :PostSubscriptionResponseBad, ::File.join(__dir__, "DFS/types/post_subscription_response_bad")
    autoload :PostRevenueResponseBadErrorsItem, ::File.join(__dir__, "DFS/types/post_revenue_response_bad_errors_item")
    autoload :PostRevenueResponseBad, ::File.join(__dir__, "DFS/types/post_revenue_response_bad")
    autoload :GetJobIDResponse, ::File.join(__dir__, "DFS/types/get_job_id_response")
    autoload :GetJobIDResponseBadErrorsItem, ::File.join(__dir__, "DFS/types/get_job_id_response_bad_errors_item")
    autoload :GetJobIDResponseBad, ::File.join(__dir__, "DFS/types/get_job_id_response_bad")
    autoload :GetJobsResponseItem, ::File.join(__dir__, "DFS/types/get_jobs_response_item")
    autoload :GetJobsResponse, ::File.join(__dir__, "DFS/types/get_jobs_response")
    autoload :GetDownloadIDResponseBadErrorsItem, ::File.join(__dir__, "DFS/types/get_download_id_response_bad_errors_item")
    autoload :GetDownloadIDResponseBad, ::File.join(__dir__, "DFS/types/get_download_id_response_bad")
    autoload :AuthFailureResponseTimestamp, ::File.join(__dir__, "DFS/types/auth_failure_response_timestamp")
    autoload :AuthFailureResponse, ::File.join(__dir__, "DFS/types/auth_failure_response")
    autoload :GetEventsResponseEventsItemDataContact, ::File.join(__dir__, "DFS/types/get_events_response_events_item_data_contact")
    autoload :GetEventsResponseEventsItemDataAddress, ::File.join(__dir__, "DFS/types/get_events_response_events_item_data_address")
    autoload :GetEventsResponseEventsItemDataLookup, ::File.join(__dir__, "DFS/types/get_events_response_events_item_data_lookup")
    autoload :GetEventsResponseEventsItemData, ::File.join(__dir__, "DFS/types/get_events_response_events_item_data")
    autoload :EventType, ::File.join(__dir__, "DFS/types/event_type")
    autoload :GetEventsResponseEventsItem, ::File.join(__dir__, "DFS/types/get_events_response_events_item")
    autoload :InnerDataContact, ::File.join(__dir__, "DFS/types/inner_data_contact")
    autoload :InnerDataAddress, ::File.join(__dir__, "DFS/types/inner_data_address")
    autoload :InnerDataLookup, ::File.join(__dir__, "DFS/types/inner_data_lookup")
    autoload :InnerData, ::File.join(__dir__, "DFS/types/inner_data")
    autoload :GetEventsResponseDataItem, ::File.join(__dir__, "DFS/types/get_events_response_data_item")
    autoload :GetEventsResponse, ::File.join(__dir__, "DFS/types/get_events_response")
    autoload :GetEventsResponseUnprocessedEventsItemDataContact, ::File.join(__dir__, "DFS/types/get_events_response_unprocessed_events_item_data_contact")
    autoload :GetEventsResponseUnprocessedEventsItemDataAddress, ::File.join(__dir__, "DFS/types/get_events_response_unprocessed_events_item_data_address")
    autoload :GetEventsResponseUnprocessedEventsItemDataLookup, ::File.join(__dir__, "DFS/types/get_events_response_unprocessed_events_item_data_lookup")
    autoload :GetEventsResponseUnprocessedEventsItemData, ::File.join(__dir__, "DFS/types/get_events_response_unprocessed_events_item_data")
    autoload :GetEventsResponseUnprocessedEventsItem, ::File.join(__dir__, "DFS/types/get_events_response_unprocessed_events_item")
    autoload :InnerDataUnprocessedContact, ::File.join(__dir__, "DFS/types/inner_data_unprocessed_contact")
    autoload :InnerDataUnprocessedAddress, ::File.join(__dir__, "DFS/types/inner_data_unprocessed_address")
    autoload :InnerDataUnprocessedLookup, ::File.join(__dir__, "DFS/types/inner_data_unprocessed_lookup")
    autoload :InnerDataUnprocessed, ::File.join(__dir__, "DFS/types/inner_data_unprocessed")
    autoload :GetEventsResponseUnprocessedDataItem, ::File.join(__dir__, "DFS/types/get_events_response_unprocessed_data_item")
    autoload :GetEventsResponseUnprocessed, ::File.join(__dir__, "DFS/types/get_events_response_unprocessed")
    autoload :EventsUpdateResponseDataContact, ::File.join(__dir__, "DFS/types/events_update_response_data_contact")
    autoload :EventsUpdateResponseDataAddress, ::File.join(__dir__, "DFS/types/events_update_response_data_address")
    autoload :EventsUpdateResponseDataLookup, ::File.join(__dir__, "DFS/types/events_update_response_data_lookup")
    autoload :EventsUpdateResponseData, ::File.join(__dir__, "DFS/types/events_update_response_data")
    autoload :EventsUpdateResponse, ::File.join(__dir__, "DFS/types/events_update_response")
    autoload :EventsUpdateError400NotFoundEventsItemError, ::File.join(__dir__, "DFS/types/events_update_error400not_found_events_item_error")
    autoload :EventsUpdateError400NotFoundEventsItem, ::File.join(__dir__, "DFS/types/events_update_error400not_found_events_item")
    autoload :EventsUpdateError400NotFound, ::File.join(__dir__, "DFS/types/events_update_error400not_found")
    autoload :InvoiceItemItemTaxesItem, ::File.join(__dir__, "DFS/types/invoice_item_item_taxes_item")
    autoload :InvoiceItem, ::File.join(__dir__, "DFS/types/invoice_item")
    autoload :Contact, ::File.join(__dir__, "DFS/types/contact")
    autoload :Address, ::File.join(__dir__, "DFS/types/address")
    autoload :Organization, ::File.join(__dir__, "DFS/types/organization")
    autoload :InvoiceTotals, ::File.join(__dir__, "DFS/types/invoice_totals")
    autoload :InvoiceType, ::File.join(__dir__, "DFS/types/invoice_type")
    autoload :InvoiceStatus, ::File.join(__dir__, "DFS/types/invoice_status")
    autoload :InvoicePostResponse, ::File.join(__dir__, "DFS/types/invoice_post_response")
    autoload :InvoiceGetResponse, ::File.join(__dir__, "DFS/types/invoice_get_response")
    autoload :ErrorNotFoundResponse, ::File.join(__dir__, "DFS/types/error_not_found_response")
    autoload :GetOrdersByIDPayment, ::File.join(__dir__, "DFS/types/get_orders_by_id_payment")
    autoload :GetOrdersByIDCustomer, ::File.join(__dir__, "DFS/types/get_orders_by_id_customer")
    autoload :GetOrdersByIDAddress, ::File.join(__dir__, "DFS/types/get_orders_by_id_address")
    autoload :GetOrdersByIDRecipientAddress, ::File.join(__dir__, "DFS/types/get_orders_by_id_recipient_address")
    autoload :GetOrdersByIDRecipient, ::File.join(__dir__, "DFS/types/get_orders_by_id_recipient")
    autoload :GetOrdersByIDRecipientsItem, ::File.join(__dir__, "DFS/types/get_orders_by_id_recipients_item")
    autoload :GetOrdersByIDNotesItem, ::File.join(__dir__, "DFS/types/get_orders_by_id_notes_item")
    autoload :GetOrdersByIDItemsItemDriver, ::File.join(__dir__, "DFS/types/get_orders_by_id_items_item_driver")
    autoload :GetOrdersByIDItemsItemWithholdings, ::File.join(__dir__, "DFS/types/get_orders_by_id_items_item_withholdings")
    autoload :GetOrdersByIDItemsItem, ::File.join(__dir__, "DFS/types/get_orders_by_id_items_item")
    autoload :GetOrdersByID, ::File.join(__dir__, "DFS/types/get_orders_by_id")
    autoload :GetAllOrdersOrdersItem, ::File.join(__dir__, "DFS/types/get_all_orders_orders_item")
    autoload :GetAllOrders, ::File.join(__dir__, "DFS/types/get_all_orders")
    autoload :UpdateOrderTagsResponseOrdersItem, ::File.join(__dir__, "DFS/types/update_order_tags_response_orders_item")
    autoload :UpdateOrderTagsResponse, ::File.join(__dir__, "DFS/types/update_order_tags_response")
    autoload :UpdateOrderTagsError400NotFoundOrdersItemError, ::File.join(__dir__, "DFS/types/update_order_tags_error400not_found_orders_item_error")
    autoload :UpdateOrderTagsError400NotFoundOrdersItem, ::File.join(__dir__, "DFS/types/update_order_tags_error400not_found_orders_item")
    autoload :UpdateOrderTagsError400NotFound, ::File.join(__dir__, "DFS/types/update_order_tags_error400not_found")
    autoload :UpdateOrderTagsError400NotValidOrdersItemError, ::File.join(__dir__, "DFS/types/update_order_tags_error400not_valid_orders_item_error")
    autoload :UpdateOrderTagsError400NotValidOrdersItem, ::File.join(__dir__, "DFS/types/update_order_tags_error400not_valid_orders_item")
    autoload :UpdateOrderTagsError400NotValid, ::File.join(__dir__, "DFS/types/update_order_tags_error400not_valid")
    autoload :GetOrdersByIDErrorOrdersItemError, ::File.join(__dir__, "DFS/types/get_orders_by_id_error_orders_item_error")
    autoload :GetOrdersByIDErrorOrdersItem, ::File.join(__dir__, "DFS/types/get_orders_by_id_error_orders_item")
    autoload :GetOrdersByIDError, ::File.join(__dir__, "DFS/types/get_orders_by_id_error")
    autoload :CreateOrUpdateProductsResponseProductsItem, ::File.join(__dir__, "DFS/types/create_or_update_products_response_products_item")
    autoload :CreateOrUpdateProductsResponse, ::File.join(__dir__, "DFS/types/create_or_update_products_response")
    autoload :ProductOffersResponses, ::File.join(__dir__, "DFS/types/product_offers_responses")
    autoload :CreateorupdateProductOffersErrorError, ::File.join(__dir__, "DFS/types/createorupdate_product_offers_error_error")
    autoload :CreateorupdateProductOffersError, ::File.join(__dir__, "DFS/types/createorupdate_product_offers_error")
    autoload :GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemType, ::File.join(__dir__, "DFS/types/get_all_offersfor_product_by_offer_type_success_response_products_item_offers_item_type")
    autoload :GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemDisplay, ::File.join(__dir__, "DFS/types/get_all_offersfor_product_by_offer_type_success_response_products_item_offers_item_display")
    autoload :GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItem, ::File.join(__dir__, "DFS/types/get_all_offersfor_product_by_offer_type_success_response_products_item_offers_item")
    autoload :GetAllOffersforProductByOfferTypeSuccessResponseProductsItem, ::File.join(__dir__, "DFS/types/get_all_offersfor_product_by_offer_type_success_response_products_item")
    autoload :GetAllOffersforProductByOfferTypeSuccessResponse, ::File.join(__dir__, "DFS/types/get_all_offersfor_product_by_offer_type_success_response")
    autoload :GetProductsOffersErrorResponse400ProductsItemError, ::File.join(__dir__, "DFS/types/get_products_offers_error_response400products_item_error")
    autoload :GetProductsOffersErrorResponse400ProductsItem, ::File.join(__dir__, "DFS/types/get_products_offers_error_response400products_item")
    autoload :GetProductsOffersErrorResponse400, ::File.join(__dir__, "DFS/types/get_products_offers_error_response400")
    autoload :DeleteProductSuccessResponseProductsItem, ::File.join(__dir__, "DFS/types/delete_product_success_response_products_item")
    autoload :DeleteProductSuccessResponse, ::File.join(__dir__, "DFS/types/delete_product_success_response")
    autoload :DeleteProductErrorResponse400ProductsItemError, ::File.join(__dir__, "DFS/types/delete_product_error_response400products_item_error")
    autoload :DeleteProductErrorResponse400ProductsItem, ::File.join(__dir__, "DFS/types/delete_product_error_response400products_item")
    autoload :DeleteProductErrorResponse400, ::File.join(__dir__, "DFS/types/delete_product_error_response400")
    autoload :GetAllProducts, ::File.join(__dir__, "DFS/types/get_all_products")
    autoload :GetProductsByPthProductsItemDisplay, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_display")
    autoload :GetProductsByPthProductsItemDescriptionSummary, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_description_summary")
    autoload :GetProductsByPthProductsItemDescriptionAction, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_description_action")
    autoload :GetProductsByPthProductsItemDescriptionFull, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_description_full")
    autoload :GetProductsByPthProductsItemDescription, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_description")
    autoload :GetProductsByPthProductsItemVisibility, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_visibility")
    autoload :GetProductsByPthProductsItemOffersItemType, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_offers_item_type")
    autoload :GetProductsByPthProductsItemOffersItemDisplay, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_offers_item_display")
    autoload :GetProductsByPthProductsItemOffersItem, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_offers_item")
    autoload :GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Applicability, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_fulfillments_sub_auto_addon_file0applicability")
    autoload :GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0Behavior, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_fulfillments_sub_auto_addon_file0behavior")
    autoload :GetProductsByPthProductsItemFulfillmentsSubAutoAddonFile0, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_fulfillments_sub_auto_addon_file0")
    autoload :GetProductsByPthProductsItemFulfillments, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_fulfillments")
    autoload :GetProductsByPthProductsItemFormat, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_format")
    autoload :GetProductsByPthProductsItemPricingInterval, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_interval")
    autoload :GetProductsByPthProductsItemPricingQuantityBehavior, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_quantity_behavior")
    autoload :GetProductsByPthProductsItemPricingPrice, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_price")
    autoload :GetProductsByPthProductsItemPricingQuantityDiscountsValue, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_quantity_discounts_value")
    autoload :GetProductsByPthProductsItemPricingSetupFeePrice, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_setup_fee_price")
    autoload :GetProductsByPthProductsItemPricingSetupFeeTitle, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_setup_fee_title")
    autoload :GetProductsByPthProductsItemPricingSetupFee, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_setup_fee")
    autoload :GetProductsByPthProductsItemPricingReminderNotificationInterval, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_reminder_notification_interval")
    autoload :GetProductsByPthProductsItemPricingReminderNotification, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_reminder_notification")
    autoload :GetProductsByPthProductsItemPricingOverdueNotificationInterval, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_overdue_notification_interval")
    autoload :GetProductsByPthProductsItemPricingOverdueNotification, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_overdue_notification")
    autoload :GetProductsByPthProductsItemPricingCancellationInterval, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_cancellation_interval")
    autoload :GetProductsByPthProductsItemPricingCancellation, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing_cancellation")
    autoload :GetProductsByPthProductsItemPricing, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item_pricing")
    autoload :GetProductsByPthProductsItem, ::File.join(__dir__, "DFS/types/get_products_by_pth_products_item")
    autoload :GetProductsByPth, ::File.join(__dir__, "DFS/types/get_products_by_pth")
    autoload :GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountReason, ::File.join(__dir__, "DFS/types/get_all_product_price_success_response_products_item_pricing_us_discount_reason")
    autoload :GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountPeriodCount, ::File.join(__dir__, "DFS/types/get_all_product_price_success_response_products_item_pricing_us_discount_period_count")
    autoload :GetAllProductPriceSuccessResponseProductsItemPricingUsAvailable, ::File.join(__dir__, "DFS/types/get_all_product_price_success_response_products_item_pricing_us_available")
    autoload :GetAllProductPriceSuccessResponseProductsItemPricingUsSetupFeeReason, ::File.join(__dir__, "DFS/types/get_all_product_price_success_response_products_item_pricing_us_setup_fee_reason")
    autoload :DiscountAppliedToProduct, ::File.join(__dir__, "DFS/types/discount_applied_to_product")
    autoload :GetAllProductPriceSuccessResponseProductsItemPricingUs, ::File.join(__dir__, "DFS/types/get_all_product_price_success_response_products_item_pricing_us")
    autoload :GetAllProductPriceSuccessResponseProductsItemPricing, ::File.join(__dir__, "DFS/types/get_all_product_price_success_response_products_item_pricing")
    autoload :GetAllProductPriceSuccessResponseProductsItem, ::File.join(__dir__, "DFS/types/get_all_product_price_success_response_products_item")
    autoload :GetAllProductPriceSuccessResponse, ::File.join(__dir__, "DFS/types/get_all_product_price_success_response")
    autoload :GetProductPriceSuccessResponseProductsItemPricingUsDiscountReason, ::File.join(__dir__, "DFS/types/get_product_price_success_response_products_item_pricing_us_discount_reason")
    autoload :GetProductPriceSuccessResponseProductsItemPricingUsDiscountPeriodCount, ::File.join(__dir__, "DFS/types/get_product_price_success_response_products_item_pricing_us_discount_period_count")
    autoload :GetProductPriceSuccessResponseProductsItemPricingUsAvailable, ::File.join(__dir__, "DFS/types/get_product_price_success_response_products_item_pricing_us_available")
    autoload :GetProductPriceSuccessResponseProductsItemPricingUsSetupFeeReason, ::File.join(__dir__, "DFS/types/get_product_price_success_response_products_item_pricing_us_setup_fee_reason")
    autoload :GetProductPriceSuccessResponseProductsItemPricingUs, ::File.join(__dir__, "DFS/types/get_product_price_success_response_products_item_pricing_us")
    autoload :GetProductPriceSuccessResponseProductsItemPricing, ::File.join(__dir__, "DFS/types/get_product_price_success_response_products_item_pricing")
    autoload :GetProductPriceSuccessResponseProductsItem, ::File.join(__dir__, "DFS/types/get_product_price_success_response_products_item")
    autoload :GetProductPriceSuccessResponse, ::File.join(__dir__, "DFS/types/get_product_price_success_response")
    autoload :TaxGroupItemPricing, ::File.join(__dir__, "DFS/types/tax_group_item_pricing")
    autoload :TaxGroupItem, ::File.join(__dir__, "DFS/types/tax_group_item")
    autoload :TaxGroup, ::File.join(__dir__, "DFS/types/tax_group")
    autoload :TaxResultItemError, ::File.join(__dir__, "DFS/types/tax_result_item_error")
    autoload :TaxDetail, ::File.join(__dir__, "DFS/types/tax_detail")
    autoload :ProductTotal, ::File.join(__dir__, "DFS/types/product_total")
    autoload :TaxResultItem, ::File.join(__dir__, "DFS/types/tax_result_item")
    autoload :TaxResult, ::File.join(__dir__, "DFS/types/tax_result")
    autoload :TaxResponse, ::File.join(__dir__, "DFS/types/tax_response")
    autoload :TaxErrorResponse400Error, ::File.join(__dir__, "DFS/types/tax_error_response400error")
    autoload :TaxErrorResponse400, ::File.join(__dir__, "DFS/types/tax_error_response400")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemCreatedBy, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_created_by")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemFulfillmentTerm, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_fulfillment_term")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemRenewIntoProductsItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_renew_into_products_item")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemTaxesItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_taxes_item")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemRulesItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_price_detail_plans_item_prices_it_c2e420")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_price_detail_plans_item_prices_it_2be3fe")
    autoload :DiscountApplied, ::File.join(__dir__, "DFS/types/discount_applied")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_price_detail_plans_item_prices_item")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_price_detail_plans_item")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetail, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_price_detail")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItemIntervalsItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_notifications_item_intervals_item")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_notifications_item")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsDisplay, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_product_descriptions_display")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsSummary, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_product_descriptions_summary")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptions, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item_product_descriptions")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemItemsItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_items_item")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemRecipient, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_recipient")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemRecipientAddress, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_recipient_address")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemStatus, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_status")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemStatusHistoryItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_status_history_item")
    autoload :ListAllQuotesResponseEmbeddedQuotesItemTagsItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item_tags_item")
    autoload :ListAllQuotesResponseEmbeddedQuotesItem, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded_quotes_item")
    autoload :ListAllQuotesResponseEmbedded, ::File.join(__dir__, "DFS/types/list_all_quotes_response_embedded")
    autoload :ListAllQuotesResponse, ::File.join(__dir__, "DFS/types/list_all_quotes_response")
    autoload :QuoteCreatedBy, ::File.join(__dir__, "DFS/types/quote_created_by")
    autoload :QuoteFulfillmentTerm, ::File.join(__dir__, "DFS/types/quote_fulfillment_term")
    autoload :QuoteItemsItemRenewIntoProductsItem, ::File.join(__dir__, "DFS/types/quote_items_item_renew_into_products_item")
    autoload :QuoteItemsItemTaxesItem, ::File.join(__dir__, "DFS/types/quote_items_item_taxes_item")
    autoload :QuoteItemsItemPriceDetailPlansItemPricesItemRulesItem, ::File.join(__dir__, "DFS/types/quote_items_item_price_detail_plans_item_prices_item_rules_item")
    autoload :QuoteItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem, ::File.join(__dir__, "DFS/types/quote_items_item_price_detail_plans_item_prices_item_discount_tiers_item")
    autoload :QuoteItemsItemPriceDetailPlansItemPricesItem, ::File.join(__dir__, "DFS/types/quote_items_item_price_detail_plans_item_prices_item")
    autoload :QuoteItemsItemPriceDetailPlansItem, ::File.join(__dir__, "DFS/types/quote_items_item_price_detail_plans_item")
    autoload :QuoteItemsItemPriceDetail, ::File.join(__dir__, "DFS/types/quote_items_item_price_detail")
    autoload :QuoteItemsItemNotificationsItemIntervalsItem, ::File.join(__dir__, "DFS/types/quote_items_item_notifications_item_intervals_item")
    autoload :QuoteItemsItemNotificationsItem, ::File.join(__dir__, "DFS/types/quote_items_item_notifications_item")
    autoload :QuoteItemsItemProductDescriptionsDisplay, ::File.join(__dir__, "DFS/types/quote_items_item_product_descriptions_display")
    autoload :QuoteItemsItemProductDescriptionsSummary, ::File.join(__dir__, "DFS/types/quote_items_item_product_descriptions_summary")
    autoload :QuoteItemsItemProductDescriptions, ::File.join(__dir__, "DFS/types/quote_items_item_product_descriptions")
    autoload :QuoteItemsItem, ::File.join(__dir__, "DFS/types/quote_items_item")
    autoload :QuoteRecipient, ::File.join(__dir__, "DFS/types/quote_recipient")
    autoload :QuoteRecipientAddress, ::File.join(__dir__, "DFS/types/quote_recipient_address")
    autoload :QuoteStatus, ::File.join(__dir__, "DFS/types/quote_status")
    autoload :QuoteStatusHistoryItem, ::File.join(__dir__, "DFS/types/quote_status_history_item")
    autoload :QuoteTagsItem, ::File.join(__dir__, "DFS/types/quote_tags_item")
    autoload :Quote, ::File.join(__dir__, "DFS/types/quote")
    autoload :PostReturnsResponseReturnsItemPayment, ::File.join(__dir__, "DFS/types/post_returns_response_returns_item_payment")
    autoload :PostReturnsResponseReturnsItemOriginal, ::File.join(__dir__, "DFS/types/post_returns_response_returns_item_original")
    autoload :PostReturnsResponseReturnsItemCustomer, ::File.join(__dir__, "DFS/types/post_returns_response_returns_item_customer")
    autoload :PostReturnsResponseReturnsItemItemsItemWithholdings, ::File.join(__dir__, "DFS/types/post_returns_response_returns_item_items_item_withholdings")
    autoload :PostReturnsResponseReturnsItemItemsItem, ::File.join(__dir__, "DFS/types/post_returns_response_returns_item_items_item")
    autoload :PostReturnsResponseReturnsItem, ::File.join(__dir__, "DFS/types/post_returns_response_returns_item")
    autoload :PostReturnsResponse, ::File.join(__dir__, "DFS/types/post_returns_response")
    autoload :GetReturnsResponseReturnsItemPayment, ::File.join(__dir__, "DFS/types/get_returns_response_returns_item_payment")
    autoload :GetReturnsResponseReturnsItemOriginal, ::File.join(__dir__, "DFS/types/get_returns_response_returns_item_original")
    autoload :GetReturnsResponseReturnsItemCustomer, ::File.join(__dir__, "DFS/types/get_returns_response_returns_item_customer")
    autoload :GetReturnsResponseReturnsItemItemsItemWithholdings, ::File.join(__dir__, "DFS/types/get_returns_response_returns_item_items_item_withholdings")
    autoload :GetReturnsResponseReturnsItemItemsItem, ::File.join(__dir__, "DFS/types/get_returns_response_returns_item_items_item")
    autoload :GetReturnsResponseReturnsItem, ::File.join(__dir__, "DFS/types/get_returns_response_returns_item")
    autoload :GetReturnsResponse, ::File.join(__dir__, "DFS/types/get_returns_response")
    autoload :PostReturns400ErrorResponseReturnsItemError, ::File.join(__dir__, "DFS/types/post_returns400error_response_returns_item_error")
    autoload :PostReturns400ErrorResponseReturnsItem, ::File.join(__dir__, "DFS/types/post_returns400error_response_returns_item")
    autoload :PostReturns400ErrorResponse, ::File.join(__dir__, "DFS/types/post_returns400error_response")
    autoload :GetASubscriptionResponseAddonsItem, ::File.join(__dir__, "DFS/types/get_a_subscription_response_addons_item")
    autoload :GetASubscriptionResponse, ::File.join(__dir__, "DFS/types/get_a_subscription_response")
    autoload :GetAllSubscriptionsInstancesResponseSubscriptionsItem, ::File.join(__dir__, "DFS/types/get_all_subscriptions_instances_response_subscriptions_item")
    autoload :GetAllSubscriptionsInstancesResponse, ::File.join(__dir__, "DFS/types/get_all_subscriptions_instances_response")
    autoload :UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod, ::File.join(__dir__, "DFS/types/update_subscription_response_subscriptions_item_proration_regular_period")
    autoload :UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod, ::File.join(__dir__, "DFS/types/update_subscription_response_subscriptions_item_proration_next_price_per_period_period")
    autoload :UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod, ::File.join(__dir__, "DFS/types/update_subscription_response_subscriptions_item_proration_next_price_per_period")
    autoload :UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod, ::File.join(__dir__, "DFS/types/update_subscription_response_subscriptions_item_proration_previous_price_per_period_period")
    autoload :UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod, ::File.join(__dir__, "DFS/types/update_subscription_response_subscriptions_item_proration_previous_price_per_period")
    autoload :UpdateSubscriptionResponseSubscriptionsItemProration, ::File.join(__dir__, "DFS/types/update_subscription_response_subscriptions_item_proration")
    autoload :UpdateSubscriptionResponseSubscriptionsItem, ::File.join(__dir__, "DFS/types/update_subscription_response_subscriptions_item")
    autoload :UpdateSubscriptionResponse, ::File.join(__dir__, "DFS/types/update_subscription_response")
    autoload :CancelSubscriptionResponseSubscriptionsItem, ::File.join(__dir__, "DFS/types/cancel_subscription_response_subscriptions_item")
    autoload :CancelSubscriptionResponse, ::File.join(__dir__, "DFS/types/cancel_subscription_response")
    autoload :SubscriptionEntriesResponseItemOrderPayment, ::File.join(__dir__, "DFS/types/subscription_entries_response_item_order_payment")
    autoload :SubscriptionEntriesResponseItemOrderCustomer, ::File.join(__dir__, "DFS/types/subscription_entries_response_item_order_customer")
    autoload :SubscriptionEntriesResponseItemOrderAddress, ::File.join(__dir__, "DFS/types/subscription_entries_response_item_order_address")
    autoload :SubscriptionEntriesResponseRecipientAddress, ::File.join(__dir__, "DFS/types/subscription_entries_response_recipient_address")
    autoload :SubscriptionEntriesResponseRecipient, ::File.join(__dir__, "DFS/types/subscription_entries_response_recipient")
    autoload :SubscriptionEntriesResponseItemOrderRecipientsItem, ::File.join(__dir__, "DFS/types/subscription_entries_response_item_order_recipients_item")
    autoload :SubscriptionEntriesResponseItemOrderItemsItemAttributes, ::File.join(__dir__, "DFS/types/subscription_entries_response_item_order_items_item_attributes")
    autoload :SubscriptionEntriesResponseItemOrderItemsItemFulfillments, ::File.join(__dir__, "DFS/types/subscription_entries_response_item_order_items_item_fulfillments")
    autoload :SubscriptionEntriesResponseItemOrderItemsItemWithholdings, ::File.join(__dir__, "DFS/types/subscription_entries_response_item_order_items_item_withholdings")
    autoload :SubscriptionEntriesResponseItemOrderItemsItem, ::File.join(__dir__, "DFS/types/subscription_entries_response_item_order_items_item")
    autoload :SubscriptionEntriesResponseItemOrderReturnsItem, ::File.join(__dir__, "DFS/types/subscription_entries_response_item_order_returns_item")
    autoload :SubscriptionEntriesResponseItemOrder, ::File.join(__dir__, "DFS/types/subscription_entries_response_item_order")
    autoload :SubscriptionEntriesResponseItem, ::File.join(__dir__, "DFS/types/subscription_entries_response_item")
    autoload :SubscriptionEntriesResponse, ::File.join(__dir__, "DFS/types/subscription_entries_response")
    autoload :ChargeSubscriptionResponseSubscriptionsItemResult, ::File.join(__dir__, "DFS/types/charge_subscription_response_subscriptions_item_result")
    autoload :ChargeSubscriptionResponseSubscriptionsItemError, ::File.join(__dir__, "DFS/types/charge_subscription_response_subscriptions_item_error")
    autoload :ChargeSubscriptionResponseSubscriptionsItem, ::File.join(__dir__, "DFS/types/charge_subscription_response_subscriptions_item")
    autoload :ChargeSubscriptionResponse, ::File.join(__dir__, "DFS/types/charge_subscription_response")
    autoload :PauseSubscriptionResponsePaymentReminder, ::File.join(__dir__, "DFS/types/pause_subscription_response_payment_reminder")
    autoload :PauseSubscriptionResponsePaymentOverdue, ::File.join(__dir__, "DFS/types/pause_subscription_response_payment_overdue")
    autoload :PauseSubscriptionResponseCancellationSetting, ::File.join(__dir__, "DFS/types/pause_subscription_response_cancellation_setting")
    autoload :PauseSubscriptionResponseInstructionsItem, ::File.join(__dir__, "DFS/types/pause_subscription_response_instructions_item")
    autoload :PauseSubscriptionResponse, ::File.join(__dir__, "DFS/types/pause_subscription_response")
    autoload :ResumeSubscriptionResponsePaymentReminder, ::File.join(__dir__, "DFS/types/resume_subscription_response_payment_reminder")
    autoload :ResumeSubscriptionResponsePaymentOverdue, ::File.join(__dir__, "DFS/types/resume_subscription_response_payment_overdue")
    autoload :ResumeSubscriptionResponseCancellationSetting, ::File.join(__dir__, "DFS/types/resume_subscription_response_cancellation_setting")
    autoload :ResumeSubscriptionResponseInstructionsItem, ::File.join(__dir__, "DFS/types/resume_subscription_response_instructions_item")
    autoload :ResumeSubscriptionResponse, ::File.join(__dir__, "DFS/types/resume_subscription_response")
    autoload :ConvertExpiredTrialWithoutPaymentMethodResponseItemsItem, ::File.join(__dir__, "DFS/types/convert_expired_trial_without_payment_method_response_items_item")
    autoload :ConvertExpiredTrialWithoutPaymentMethodResponse, ::File.join(__dir__, "DFS/types/convert_expired_trial_without_payment_method_response")
    autoload :SubscriptionHistoryResponseChangesItem, ::File.join(__dir__, "DFS/types/subscription_history_response_changes_item")
    autoload :SubscriptionHistoryResponse, ::File.join(__dir__, "DFS/types/subscription_history_response")
    autoload :RetrieveSubscriptionErrorResponse400Error, ::File.join(__dir__, "DFS/types/retrieve_subscription_error_response400error")
    autoload :RetrieveSubscriptionErrorResponse400SubscriptionsItemError, ::File.join(__dir__, "DFS/types/retrieve_subscription_error_response400subscriptions_item_error")
    autoload :RetrieveSubscriptionErrorResponse400SubscriptionsItem, ::File.join(__dir__, "DFS/types/retrieve_subscription_error_response400subscriptions_item")
    autoload :RetrieveSubscriptionErrorResponse400, ::File.join(__dir__, "DFS/types/retrieve_subscription_error_response400")
    autoload :SubscriptionCancelErrorResponseError, ::File.join(__dir__, "DFS/types/subscription_cancel_error_response_error")
    autoload :SubscriptionCancelErrorResponse, ::File.join(__dir__, "DFS/types/subscription_cancel_error_response")
    autoload :SubscriptionEntriesErrorResponse, ::File.join(__dir__, "DFS/types/subscription_entries_error_response")
    autoload :ChargeSubscriptionErrorResponseSubscriptionsItemError, ::File.join(__dir__, "DFS/types/charge_subscription_error_response_subscriptions_item_error")
    autoload :ChargeSubscriptionErrorResponseSubscriptionsItem, ::File.join(__dir__, "DFS/types/charge_subscription_error_response_subscriptions_item")
    autoload :ChargeSubscriptionErrorResponse, ::File.join(__dir__, "DFS/types/charge_subscription_error_response")
    autoload :PauseSubscriptionErrorResponseError, ::File.join(__dir__, "DFS/types/pause_subscription_error_response_error")
    autoload :PauseSubscriptionErrorResponse, ::File.join(__dir__, "DFS/types/pause_subscription_error_response")
    autoload :ResumeSubscriptionErrorResponseError, ::File.join(__dir__, "DFS/types/resume_subscription_error_response_error")
    autoload :ResumeSubscriptionErrorResponse, ::File.join(__dir__, "DFS/types/resume_subscription_error_response")
    autoload :ConvertSubscriptionErrorResponseError, ::File.join(__dir__, "DFS/types/convert_subscription_error_response_error")
    autoload :ConvertSubscriptionErrorResponse, ::File.join(__dir__, "DFS/types/convert_subscription_error_response")
    autoload :SubscriptionHistoryErrorResponseSubscriptionsItemError, ::File.join(__dir__, "DFS/types/subscription_history_error_response_subscriptions_item_error")
    autoload :SubscriptionHistoryErrorResponseSubscriptionsItem, ::File.join(__dir__, "DFS/types/subscription_history_error_response_subscriptions_item")
    autoload :SubscriptionHistoryErrorResponse, ::File.join(__dir__, "DFS/types/subscription_history_error_response")
    autoload :ProformaCreateInvoiceResponseInvoiceTotalPrice, ::File.join(__dir__, "DFS/types/proforma_create_invoice_response_invoice_total_price")
    autoload :ProformaCreateInvoiceResponseInvoice, ::File.join(__dir__, "DFS/types/proforma_create_invoice_response_invoice")
    autoload :ProformaCreateInvoiceResponseProformaInvoiceHeader, ::File.join(__dir__, "DFS/types/proforma_create_invoice_response_proforma_invoice_header")
    autoload :ProformaCreateInvoiceResponseSupportContact, ::File.join(__dir__, "DFS/types/proforma_create_invoice_response_support_contact")
    autoload :ProformaCreateInvoiceResponseMerchantContact, ::File.join(__dir__, "DFS/types/proforma_create_invoice_response_merchant_contact")
    autoload :ProformaCreateInvoiceResponseCoTerm, ::File.join(__dir__, "DFS/types/proforma_create_invoice_response_co_term")
    autoload :ProformaCreateInvoiceResponseContactAddress, ::File.join(__dir__, "DFS/types/proforma_create_invoice_response_contact_address")
    autoload :ProformaCreateInvoiceResponseContact, ::File.join(__dir__, "DFS/types/proforma_create_invoice_response_contact")
    autoload :ProformaCreateInvoiceResponseItemsPrice, ::File.join(__dir__, "DFS/types/proforma_create_invoice_response_items_price")
    autoload :ProformaCreateInvoiceResponseItems, ::File.join(__dir__, "DFS/types/proforma_create_invoice_response_items")
    autoload :ProformaCreateInvoiceResponse, ::File.join(__dir__, "DFS/types/proforma_create_invoice_response")
    autoload :ProformaInvoiceResponseProformaInvoiceHeader, ::File.join(__dir__, "DFS/types/proforma_invoice_response_proforma_invoice_header")
    autoload :ProformaInvoiceResponseSupportContact, ::File.join(__dir__, "DFS/types/proforma_invoice_response_support_contact")
    autoload :ProformaInvoiceResponseMerchantContact, ::File.join(__dir__, "DFS/types/proforma_invoice_response_merchant_contact")
    autoload :ProformaInvoiceResponseContactAddress, ::File.join(__dir__, "DFS/types/proforma_invoice_response_contact_address")
    autoload :ProformaInvoiceResponseContact, ::File.join(__dir__, "DFS/types/proforma_invoice_response_contact")
    autoload :DiscountAddOn, ::File.join(__dir__, "DFS/types/discount_add_on")
    autoload :ProformaInvoiceResponseItemsCurrentPlanAddonsItem, ::File.join(__dir__, "DFS/types/proforma_invoice_response_items_current_plan_addons_item")
    autoload :ProformaInvoiceResponseItemsCurrentPlan, ::File.join(__dir__, "DFS/types/proforma_invoice_response_items_current_plan")
    autoload :ProformaInvoiceResponseItemsProposedPlanAddonsItem, ::File.join(__dir__, "DFS/types/proforma_invoice_response_items_proposed_plan_addons_item")
    autoload :ProformaInvoiceResponseItemsProposedPlan, ::File.join(__dir__, "DFS/types/proforma_invoice_response_items_proposed_plan")
    autoload :ProformaInvoiceResponseItemsAmountDue, ::File.join(__dir__, "DFS/types/proforma_invoice_response_items_amount_due")
    autoload :ProformaInvoiceResponseItems, ::File.join(__dir__, "DFS/types/proforma_invoice_response_items")
    autoload :ProformaInvoiceResponse, ::File.join(__dir__, "DFS/types/proforma_invoice_response")
    autoload :Proforma400ResponseError, ::File.join(__dir__, "DFS/types/proforma400response_error")
    autoload :Proforma400Response, ::File.join(__dir__, "DFS/types/proforma400response")
    autoload :Proforma404ResponseError, ::File.join(__dir__, "DFS/types/proforma404response_error")
    autoload :Proforma404Response, ::File.join(__dir__, "DFS/types/proforma404response")
    autoload :Proforma405ResponseError, ::File.join(__dir__, "DFS/types/proforma405response_error")
    autoload :Proforma405Response, ::File.join(__dir__, "DFS/types/proforma405response")
    autoload :Proforma500ResponseError, ::File.join(__dir__, "DFS/types/proforma500response_error")
    autoload :Proforma500Response, ::File.join(__dir__, "DFS/types/proforma500response")
    autoload :EstimateSubscriptionSuccessResponseDiscountTotals, ::File.join(__dir__, "DFS/types/estimate_subscription_success_response_discount_totals")
    autoload :EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricingPrice, ::File.join(__dir__, "DFS/types/estimate_subscription_success_response_current_plan_addons_item_pricing_price")
    autoload :EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricing, ::File.join(__dir__, "DFS/types/estimate_subscription_success_response_current_plan_addons_item_pricing")
    autoload :EstimateSubscriptionSuccessResponseCurrentPlanAddonsItem, ::File.join(__dir__, "DFS/types/estimate_subscription_success_response_current_plan_addons_item")
    autoload :EstimateSubscriptionSuccessResponseCurrentPlan, ::File.join(__dir__, "DFS/types/estimate_subscription_success_response_current_plan")
    autoload :EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricingPrice, ::File.join(__dir__, "DFS/types/estimate_subscription_success_response_proposed_plan_addons_item_pricing_price")
    autoload :EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricing, ::File.join(__dir__, "DFS/types/estimate_subscription_success_response_proposed_plan_addons_item_pricing")
    autoload :EstimateSubscriptionSuccessResponseProposedPlanAddonsItem, ::File.join(__dir__, "DFS/types/estimate_subscription_success_response_proposed_plan_addons_item")
    autoload :EstimateSubscriptionSuccessResponseProposedPlan, ::File.join(__dir__, "DFS/types/estimate_subscription_success_response_proposed_plan")
    autoload :EstimateSubscriptionSuccessResponseAmountDue, ::File.join(__dir__, "DFS/types/estimate_subscription_success_response_amount_due")
    autoload :EstimateSubscriptionSuccessResponse, ::File.join(__dir__, "DFS/types/estimate_subscription_success_response")
    autoload :EstimateSubscriptionErrorResponse400Error, ::File.join(__dir__, "DFS/types/estimate_subscription_error_response400error")
    autoload :EstimateSubscriptionErrorResponse400, ::File.join(__dir__, "DFS/types/estimate_subscription_error_response400")
    autoload :EstimateSubscriptionErrorResponse404Error, ::File.join(__dir__, "DFS/types/estimate_subscription_error_response404error")
    autoload :EstimateSubscriptionErrorResponse404, ::File.join(__dir__, "DFS/types/estimate_subscription_error_response404")
    autoload :TransferSubscriptionSuccessResponseFailedSubscriptionsItem, ::File.join(__dir__, "DFS/types/transfer_subscription_success_response_failed_subscriptions_item")
    autoload :TransferSubscriptionSuccessResponse, ::File.join(__dir__, "DFS/types/transfer_subscription_success_response")
    autoload :CancelSurveyRecord, ::File.join(__dir__, "DFS/types/cancel_survey_record")
    autoload :CancelReasonID, ::File.join(__dir__, "DFS/types/cancel_reason_id")
    autoload :CancelReasonName, ::File.join(__dir__, "DFS/types/cancel_reason_name")
    autoload :CancelReason, ::File.join(__dir__, "DFS/types/cancel_reason")
    autoload :CancelSurveyResponseSubscriptionProduct, ::File.join(__dir__, "DFS/types/cancel_survey_response_subscription_product")
    autoload :CancelSurveyResponseSubscription, ::File.join(__dir__, "DFS/types/cancel_survey_response_subscription")
    autoload :CancelSurveyResponse, ::File.join(__dir__, "DFS/types/cancel_survey_response")
    autoload :CoTermGroupObjectSubscriptionsItem, ::File.join(__dir__, "DFS/types/co_term_group_object_subscriptions_item")
    autoload :GroupingCriteriaIntervalItem, ::File.join(__dir__, "DFS/types/grouping_criteria_interval_item")
    autoload :GroupingCriteriaPaymentMethodsItem, ::File.join(__dir__, "DFS/types/grouping_criteria_payment_methods_item")
    autoload :GroupingCriteria, ::File.join(__dir__, "DFS/types/grouping_criteria")
    autoload :CoTermGroupObject, ::File.join(__dir__, "DFS/types/co_term_group_object")
    autoload :CoTermCreateResponse, ::File.join(__dir__, "DFS/types/co_term_create_response")
    autoload :SubscriptionDetail, ::File.join(__dir__, "DFS/types/subscription_detail")
    autoload :CoTermDetailResponse, ::File.join(__dir__, "DFS/types/co_term_detail_response")
    autoload :SubscriptionChangeResultError, ::File.join(__dir__, "DFS/types/subscription_change_result_error")
    autoload :AddonSnapshot, ::File.join(__dir__, "DFS/types/addon_snapshot")
    autoload :PlanSnapshot, ::File.join(__dir__, "DFS/types/plan_snapshot")
    autoload :AmountDue, ::File.join(__dir__, "DFS/types/amount_due")
    autoload :DiscountTotals, ::File.join(__dir__, "DFS/types/discount_totals")
    autoload :SubscriptionChangeResult, ::File.join(__dir__, "DFS/types/subscription_change_result")
    autoload :CoTermUpdateResponse, ::File.join(__dir__, "DFS/types/co_term_update_response")
    autoload :CoTermExecutionResponse, ::File.join(__dir__, "DFS/types/co_term_execution_response")
    autoload :CoTermDeleteResponseSubscriptionsItem, ::File.join(__dir__, "DFS/types/co_term_delete_response_subscriptions_item")
    autoload :CoTermDeleteResponse, ::File.join(__dir__, "DFS/types/co_term_delete_response")
    autoload :SubscriptionEstimate, ::File.join(__dir__, "DFS/types/subscription_estimate")
    autoload :CoTermEstimateResponse, ::File.join(__dir__, "DFS/types/co_term_estimate_response")
  end

  module Invoices
    module Types
      autoload :InvoiceRequestContactsItemContactType, ::File.join(__dir__, "DFS/invoices/types/invoice_request_contacts_item_contact_type")
      autoload :InvoiceRequestContact, ::File.join(__dir__, "DFS/invoices/types/invoice_request_contact")
      autoload :InvoiceRequestContactsItemAddress, ::File.join(__dir__, "DFS/invoices/types/invoice_request_contacts_item_address")
      autoload :InvoiceRequestContactsItemOrganization, ::File.join(__dir__, "DFS/invoices/types/invoice_request_contacts_item_organization")
      autoload :InvoiceRequestContactsItem, ::File.join(__dir__, "DFS/invoices/types/invoice_request_contacts_item")
      autoload :InvoiceRequestInvoiceItemsItem, ::File.join(__dir__, "DFS/invoices/types/invoice_request_invoice_items_item")
      autoload :InvoiceRequestMode, ::File.join(__dir__, "DFS/invoices/types/invoice_request_mode")
    end
  end

  module Orders
    module Types
      autoload :ListOrdersRequestScope, ::File.join(__dir__, "DFS/orders/types/list_orders_request_scope")
      autoload :ListOrdersRequestStatus, ::File.join(__dir__, "DFS/orders/types/list_orders_request_status")
      autoload :UpdateOrderTagsRequestOrdersItemTags, ::File.join(__dir__, "DFS/orders/types/update_order_tags_request_orders_item_tags")
      autoload :UpdateOrderTagsRequestOrdersItemItemsItemAttributes, ::File.join(__dir__, "DFS/orders/types/update_order_tags_request_orders_item_items_item_attributes")
      autoload :UpdateOrderTagsRequestOrdersItemItemsItem, ::File.join(__dir__, "DFS/orders/types/update_order_tags_request_orders_item_items_item")
      autoload :UpdateOrderTagsRequestOrdersItem, ::File.join(__dir__, "DFS/orders/types/update_order_tags_request_orders_item")
    end
  end

  module Products
    module Types
      autoload :CreateoneormorenewproductsRequestProductsItemDisplay, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_display")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingPrice, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_price")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingInterval, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_interval")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingQuantityBehavior, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_quantity_behavior")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingTrialPrice, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_trial_price")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingQuantityDiscountsValue, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_quantity_discounts_value")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingDiscountReason, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_discount_reason")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingReminderNotificationInterval, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_reminder_notification_interval")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingReminderNotification, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_reminder_notification")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingOverdueNotificationInterval, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_overdue_notification_interval")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingOverdueNotification, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_overdue_notification")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingCancellationInterval, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_cancellation_interval")
      autoload :CreateoneormorenewproductsRequestProductsItemPricingCancellation, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing_cancellation")
      autoload :CreateoneormorenewproductsRequestProductsItemPricing, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_pricing")
      autoload :CreateoneormorenewproductsRequestProductsItemBadge, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_badge")
      autoload :CreateoneormorenewproductsRequestProductsItemDescriptionSummary, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_description_summary")
      autoload :CreateoneormorenewproductsRequestProductsItemDescriptionAction, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_description_action")
      autoload :CreateoneormorenewproductsRequestProductsItemDescriptionFull, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_description_full")
      autoload :CreateoneormorenewproductsRequestProductsItemDescription, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_description")
      autoload :CreateoneormorenewproductsRequestProductsItemFulfillmentInstructions, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_fulfillment_instructions")
      autoload :CreateoneormorenewproductsRequestProductsItemFulfillment, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_fulfillment")
      autoload :CreateoneormorenewproductsRequestProductsItemFormat, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_format")
      autoload :CreateoneormorenewproductsRequestProductsItemAttributes, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item_attributes")
      autoload :CreateoneormorenewproductsRequestProductsItem, ::File.join(__dir__, "DFS/products/types/createoneormorenewproducts_request_products_item")
    end

    module Offers
      module Types
        autoload :RetrieveOffersRequestType, ::File.join(__dir__, "DFS/products/offers/types/retrieve_offers_request_type")
        autoload :CreateorupdateProductOffersRequestProductsItemOffersItemType, ::File.join(__dir__, "DFS/products/offers/types/createorupdate_product_offers_request_products_item_offers_item_type")
        autoload :CreateorupdateProductOffersRequestProductsItemOffersItemDisplay, ::File.join(__dir__, "DFS/products/offers/types/createorupdate_product_offers_request_products_item_offers_item_display")
        autoload :CreateorupdateProductOffersRequestProductsItemOffersItem, ::File.join(__dir__, "DFS/products/offers/types/createorupdate_product_offers_request_products_item_offers_item")
        autoload :CreateorupdateProductOffersRequestProductsItem, ::File.join(__dir__, "DFS/products/offers/types/createorupdate_product_offers_request_products_item")
      end
    end
  end

  module Quotes
    module Types
      autoload :ListQuotesRequestStatusesItem, ::File.join(__dir__, "DFS/quotes/types/list_quotes_request_statuses_item")
      autoload :CreateQuoteRequestItemsItem, ::File.join(__dir__, "DFS/quotes/types/create_quote_request_items_item")
      autoload :CreateQuoteRequestRecipient, ::File.join(__dir__, "DFS/quotes/types/create_quote_request_recipient")
      autoload :CreateQuoteRequestRecipientAddress, ::File.join(__dir__, "DFS/quotes/types/create_quote_request_recipient_address")
      autoload :CreateQuoteRequestFulfillmentTerm, ::File.join(__dir__, "DFS/quotes/types/create_quote_request_fulfillment_term")
      autoload :CreateQuoteRequestTagsItem, ::File.join(__dir__, "DFS/quotes/types/create_quote_request_tags_item")
      autoload :UpdateQuoteRequestFulfillmentTerm, ::File.join(__dir__, "DFS/quotes/types/update_quote_request_fulfillment_term")
      autoload :UpdateQuoteRequestItemsItem, ::File.join(__dir__, "DFS/quotes/types/update_quote_request_items_item")
      autoload :UpdateQuoteRequestRecipient, ::File.join(__dir__, "DFS/quotes/types/update_quote_request_recipient")
      autoload :UpdateQuoteRequestRecipientAddress, ::File.join(__dir__, "DFS/quotes/types/update_quote_request_recipient_address")
      autoload :UpdateQuoteRequestStatus, ::File.join(__dir__, "DFS/quotes/types/update_quote_request_status")
      autoload :UpdateQuoteRequestTagsItem, ::File.join(__dir__, "DFS/quotes/types/update_quote_request_tags_item")
    end
  end

  module Returns
    module Types
      autoload :PostReturnsRequestReturnsItemReason, ::File.join(__dir__, "DFS/returns/types/post_returns_request_returns_item_reason")
      autoload :PostReturnsRequestReturnsItemNotification, ::File.join(__dir__, "DFS/returns/types/post_returns_request_returns_item_notification")
      autoload :PostReturnsRequestReturnsItemRefundType, ::File.join(__dir__, "DFS/returns/types/post_returns_request_returns_item_refund_type")
      autoload :PostReturnsRequestReturnsItemItemsItem, ::File.join(__dir__, "DFS/returns/types/post_returns_request_returns_item_items_item")
      autoload :PostReturnsRequestReturnsItem, ::File.join(__dir__, "DFS/returns/types/post_returns_request_returns_item")
    end
  end

  module Subscriptions
    module Types
      autoload :ListSubscriptionsRequestEvent, ::File.join(__dir__, "DFS/subscriptions/types/list_subscriptions_request_event")
      autoload :ListSubscriptionsRequestScope, ::File.join(__dir__, "DFS/subscriptions/types/list_subscriptions_request_scope")
      autoload :ListSubscriptionsRequestStatus, ::File.join(__dir__, "DFS/subscriptions/types/list_subscriptions_request_status")
      autoload :UpdateSubscriptionsRequestSubscriptionsItemAddonsItemPricingPrice, ::File.join(__dir__, "DFS/subscriptions/types/update_subscriptions_request_subscriptions_item_addons_item_pricing_price")
      autoload :UpdateSubscriptionsRequestSubscriptionsItemAddonsItemPricing, ::File.join(__dir__, "DFS/subscriptions/types/update_subscriptions_request_subscriptions_item_addons_item_pricing")
      autoload :UpdateSubscriptionsRequestSubscriptionsItemAddonsItem, ::File.join(__dir__, "DFS/subscriptions/types/update_subscriptions_request_subscriptions_item_addons_item")
      autoload :UpdateSubscriptionsRequestSubscriptionsItemPricingPrice, ::File.join(__dir__, "DFS/subscriptions/types/update_subscriptions_request_subscriptions_item_pricing_price")
      autoload :UpdateSubscriptionsRequestSubscriptionsItemPricing, ::File.join(__dir__, "DFS/subscriptions/types/update_subscriptions_request_subscriptions_item_pricing")
      autoload :UpdateSubscriptionsRequestSubscriptionsItem, ::File.join(__dir__, "DFS/subscriptions/types/update_subscriptions_request_subscriptions_item")
      autoload :EstimateSubscriptionsRequestPricingPrice, ::File.join(__dir__, "DFS/subscriptions/types/estimate_subscriptions_request_pricing_price")
      autoload :EstimateSubscriptionsRequestPricing, ::File.join(__dir__, "DFS/subscriptions/types/estimate_subscriptions_request_pricing")
      autoload :EstimateSubscriptionsRequestAddonsItemPricingPrice, ::File.join(__dir__, "DFS/subscriptions/types/estimate_subscriptions_request_addons_item_pricing_price")
      autoload :EstimateSubscriptionsRequestAddonsItemPricing, ::File.join(__dir__, "DFS/subscriptions/types/estimate_subscriptions_request_addons_item_pricing")
      autoload :EstimateSubscriptionsRequestAddonsItem, ::File.join(__dir__, "DFS/subscriptions/types/estimate_subscriptions_request_addons_item")
      autoload :TransferSubscriptionsRequestTargetAccountAccountAddress, ::File.join(__dir__, "DFS/subscriptions/types/transfer_subscriptions_request_target_account_account_address")
      autoload :TransferSubscriptionsRequestTargetAccountAccount, ::File.join(__dir__, "DFS/subscriptions/types/transfer_subscriptions_request_target_account_account")
      autoload :TransferSubscriptionsRequestTargetAccount, ::File.join(__dir__, "DFS/subscriptions/types/transfer_subscriptions_request_target_account")
      autoload :RetrieveSubscriptionsRequestEvent, ::File.join(__dir__, "DFS/subscriptions/types/retrieve_subscriptions_request_event")
      autoload :RetrieveSubscriptionsRequestScope, ::File.join(__dir__, "DFS/subscriptions/types/retrieve_subscriptions_request_scope")
      autoload :RetrieveSubscriptionsRequestStatus, ::File.join(__dir__, "DFS/subscriptions/types/retrieve_subscriptions_request_status")
      autoload :ChargeSubscriptionRequestSubscriptionsItemSimulate, ::File.join(__dir__, "DFS/subscriptions/types/charge_subscription_request_subscriptions_item_simulate")
      autoload :ChargeSubscriptionRequestSubscriptionsItem, ::File.join(__dir__, "DFS/subscriptions/types/charge_subscription_request_subscriptions_item")
      autoload :ListHistorySubscriptionsRequestScope, ::File.join(__dir__, "DFS/subscriptions/types/list_history_subscriptions_request_scope")
      autoload :ListHistorySubscriptionsRequestOrder, ::File.join(__dir__, "DFS/subscriptions/types/list_history_subscriptions_request_order")
    end

    module Coterm
      module Types
        autoload :CreateCoTermGroupRequestCoTermGroup, ::File.join(__dir__, "DFS/subscriptions/coterm/types/create_co_term_group_request_co_term_group")
        autoload :UpdateCoTermGroupRequestAction, ::File.join(__dir__, "DFS/subscriptions/coterm/types/update_co_term_group_request_action")
      end
    end

    module ProformaInvoice
      module Types
        autoload :CreateProformaInvoiceRequestLanguage, ::File.join(__dir__, "DFS/subscriptions/proforma_invoice/types/create_proforma_invoice_request_language")
        autoload :CreateProformaInvoiceRequestPricingPrice, ::File.join(__dir__, "DFS/subscriptions/proforma_invoice/types/create_proforma_invoice_request_pricing_price")
        autoload :CreateProformaInvoiceRequestPricing, ::File.join(__dir__, "DFS/subscriptions/proforma_invoice/types/create_proforma_invoice_request_pricing")
        autoload :RetrieveProformaInvoiceRequestLang, ::File.join(__dir__, "DFS/subscriptions/proforma_invoice/types/retrieve_proforma_invoice_request_lang")
      end
    end

    module CancelSurvey
      module Types
        autoload :RetrieveCancelSurveyRequestLang, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/types/retrieve_cancel_survey_request_lang")
      end

      module Response
        module Types
          autoload :CreateResponseRequestCancelSurveyReasonID, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/response/types/create_response_request_cancel_survey_reason_id")
          autoload :CreateResponseRequestCancelSurveyReasonName, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/response/types/create_response_request_cancel_survey_reason_name")
          autoload :CreateResponseRequestCancelSurveyLang, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/response/types/create_response_request_cancel_survey_lang")
          autoload :CreateResponseRequestCancelSurvey, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/response/types/create_response_request_cancel_survey")
          autoload :CreateResponseResponse, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/response/types/create_response_response")
          autoload :QueryResponseRequestPagination, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/response/types/query_response_request_pagination")
          autoload :QueryResponseRequestSortingField, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/response/types/query_response_request_sorting_field")
          autoload :QueryResponseRequestSortingOrder, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/response/types/query_response_request_sorting_order")
          autoload :QueryResponseRequestSorting, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/response/types/query_response_request_sorting")
          autoload :QueryResponseResponseSurveysItem, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/response/types/query_response_response_surveys_item")
          autoload :QueryResponseResponse, ::File.join(__dir__, "DFS/subscriptions/cancel_survey/response/types/query_response_response")
        end
      end
    end
  end

  module Webhooks
    module Types
      autoload :UpdateKeySecretWebhooksResponse, ::File.join(__dir__, "DFS/webhooks/types/update_key_secret_webhooks_response")
    end
  end

  module Data
    module V1
      module Types
        autoload :GenerateSubscriptionReportRequestFilter, ::File.join(__dir__, "DFS/data/v1/types/generate_subscription_report_request_filter")
        autoload :GenerateSubscriptionReportV1Response, ::File.join(__dir__, "DFS/data/v1/types/generate_subscription_report_v1response")
        autoload :GenerateRevenueReportRequestFilter, ::File.join(__dir__, "DFS/data/v1/types/generate_revenue_report_request_filter")
        autoload :GenerateRevenueReportV1Response, ::File.join(__dir__, "DFS/data/v1/types/generate_revenue_report_v1response")
      end
    end
  end
end
