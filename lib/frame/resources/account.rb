# frozen_string_literal: true

module Frame
  class Account < APIResource
    extend Frame::APIOperations::Create
    extend Frame::APIOperations::List
    include Frame::APIOperations::Save

    OBJECT_NAME = "account"

    def self.object_name
      OBJECT_NAME
    end

    DEPRECATED_METHODS = %i[geo_compliance plaid_link_token].freeze

    def self.create(params = {}, opts = {})
      request_object(:post, "/v1/accounts", params, opts)
    end

    def self.list(params = {}, opts = {})
      request_object(:get, "/v1/accounts", params, opts)
    end

    def self.retrieve(id, opts = {})
      request_object(:get, "/v1/accounts/#{CGI.escape(id)}", {}, opts)
    end

    def self.update(id, params = {}, opts = {})
      request_object(:patch, "/v1/accounts/#{CGI.escape(id)}", params, opts)
    end

    def self.disable(id, params = {}, opts = {})
      request_object(:delete, "/v1/accounts/#{CGI.escape(id)}", params, opts)
    end

    def self.search(params = {}, opts = {})
      request_object(:get, "/v1/accounts/search", params, opts)
    end

    def self.payment_methods(id, opts = {})
      request_object(:get, "/v1/accounts/#{CGI.escape(id)}/payment_methods", {}, opts)
    end

    # Creates a bank-link session for the Quiltt Connector.
    # Pass `bank_link:` to reconnect an existing bank link.
    def self.bank_link_session(id, params = {}, opts = {})
      request_object(
        :get,
        "/v1/accounts/#{CGI.escape(id)}/bank_link_session",
        params,
        opts
      )
    end

    # @deprecated Prefer {bank_link_session}. Removed at v2.
    def self.plaid_link_token(id, opts = {})
      request_object(:get, "/v1/accounts/#{CGI.escape(id)}/plaid_link_token", {}, opts)
    end

    def self.restrict(id, opts = {})
      request_object(:post, "/v1/accounts/#{CGI.escape(id)}/restrict", {}, opts)
    end

    def self.unrestrict(id, opts = {})
      request_object(:post, "/v1/accounts/#{CGI.escape(id)}/unrestrict", {}, opts)
    end

    def self.elect_payout_method(id, params = {}, opts = {})
      request_object(:post, "/v1/accounts/#{CGI.escape(id)}/elect_payout_method", params, opts)
    end

    def self.get_geo_compliance(id, opts = {})
      request_object(:get, "/v1/accounts/#{CGI.escape(id)}/geo_compliance", {}, opts)
    end

    def self.confirm_kyc_prefill(id, opts = {})
      request_object(:post, "/v1/accounts/#{CGI.escape(id)}/kyc_prefill/confirm", {}, opts)
    end

    # @deprecated Use `get_geo_compliance` instead. Removed at v2.
    def self.geo_compliance(id, opts = {})
      request_object(:get, "/v1/accounts/#{CGI.escape(id)}/geo_compliance", {}, opts)
    end

    def save(params = {}, opts = {})
      values = serialize_params(self).merge(params)
      return self if values.empty?
      updated = request_object(:patch, "/v1/accounts/#{CGI.escape(self["id"])}", values, opts)
      initialize_from(updated)
      self
    end
  end
end
