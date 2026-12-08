# frozen_string_literal: true

module Frame
  # A bank an account linked through the Connector. Holds no account numbers.
  # Once the bank is verified, Frame creates the ACH payment method and sets
  # `payment_method_id`.
  class BankLink < APIResource
    extend Frame::APIOperations::Create

    OBJECT_NAME = "bank_link"

    def self.object_name
      OBJECT_NAME
    end

    def self.create(params = {}, opts = {})
      request_object(:post, "/v1/bank_links", params, opts)
    end

    def self.retrieve(id, opts = {})
      request_object(:get, "/v1/bank_links/#{CGI.escape(id)}", {}, opts)
    end
  end
end
