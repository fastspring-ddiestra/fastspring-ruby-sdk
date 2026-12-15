# frozen_string_literal: true

module DFS
  class Client
    # @param base_url [String, nil]
    # @param username [String]
    # @param password [String]
    # @param max_retries [Integer]
    # @param timeout [Numeric]
    #
    # @return [void]
    def initialize(base_url: nil, username: ENV.fetch("FASTSPRING_USERNAME", nil), password: ENV.fetch("FASTSPRING_PASSWORD", nil), max_retries: 2, timeout: 60)
      headers = {
        "User-Agent" => "dfs-sdk/1.0.0",
        "X-Fern-Language" => "Ruby"
      }
      headers["Authorization"] = "Basic #{Base64.strict_encode64("#{username}:#{password}")}"
      @raw_client = DFS::Internal::Http::RawClient.new(
        base_url: base_url || DFS::Environment::PRODUCTION,
        headers: headers,
        max_retries: max_retries,
        timeout: timeout
      )
    end

    # @return [DFS::Accounts::Client]
    def accounts
      @accounts ||= DFS::Accounts::Client.new(client: @raw_client)
    end

    # @return [DFS::Coupons::Client]
    def coupons
      @coupons ||= DFS::Coupons::Client.new(client: @raw_client)
    end

    # @return [DFS::Events::Client]
    def events
      @events ||= DFS::Events::Client.new(client: @raw_client)
    end

    # @return [DFS::Invoices::Client]
    def invoices
      @invoices ||= DFS::Invoices::Client.new(client: @raw_client)
    end

    # @return [DFS::Orders::Client]
    def orders
      @orders ||= DFS::Orders::Client.new(client: @raw_client)
    end

    # @return [DFS::Products::Client]
    def products
      @products ||= DFS::Products::Client.new(client: @raw_client)
    end

    # @return [DFS::Quotes::Client]
    def quotes
      @quotes ||= DFS::Quotes::Client.new(client: @raw_client)
    end

    # @return [DFS::Returns::Client]
    def returns
      @returns ||= DFS::Returns::Client.new(client: @raw_client)
    end

    # @return [DFS::Subscriptions::Client]
    def subscriptions
      @subscriptions ||= DFS::Subscriptions::Client.new(client: @raw_client)
    end

    # @return [DFS::Webhooks::Client]
    def webhooks
      @webhooks ||= DFS::Webhooks::Client.new(client: @raw_client)
    end

    # @return [DFS::Data::Client]
    def data
      @data ||= DFS::Data::Client.new(client: @raw_client)
    end
  end
end
