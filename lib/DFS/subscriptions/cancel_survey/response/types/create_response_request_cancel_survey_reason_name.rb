# frozen_string_literal: true

require_relative "../../../../../DFS"

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        module Types
          module CreateResponseRequestCancelSurveyReasonName
            extend DFS::Internal::Types::Enum

            COST = "cost"
            NEED = "need"
            USABILITY = "usability"
            SUPPORT = "support"
            INTEGRATION = "integration"
            ALTERNATIVE = "alternative"
            OTHER = "other"
          end
        end
      end
    end
  end
end
