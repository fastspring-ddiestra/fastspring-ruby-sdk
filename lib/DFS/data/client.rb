# frozen_string_literal: true

module DFS
  module Data
    class Client
      # @param client [DFS::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # @return [DFS::V1::Client]
      def v1
        @v1 ||= DFS::Data::V1::Client.new(client: @client)
      end
    end
  end
end
