# frozen_string_literal: true

require "test_helper"

class TestBankLink < Minitest::Test
  include FrameTest::Fixtures
  include FrameTest::APIOperations

  def test_create_bank_link
    stub_api_request(:post, "/v1/bank_links", "bank_link.json")

    bank_link = Frame::BankLink.create(
      account: "acct_1234567890abcdef",
      connection_id: "conn_1"
    )

    assert_equal "bl_1234567890abcdef", bank_link.id
    assert_equal "bank_link", bank_link.object
    assert_equal "pending", bank_link.status
    assert_nil bank_link.payment_method_id
    assert_requested :post, "#{Frame.api_base}/v1/bank_links", times: 1
  end

  def test_retrieve_bank_link
    stub_api_request(:get, "/v1/bank_links/bl_1234567890abcdef", "bank_link.json")

    bank_link = Frame::BankLink.retrieve("bl_1234567890abcdef")
    assert_equal "bl_1234567890abcdef", bank_link.id
    assert_equal "bank_link", bank_link.object
    assert_equal "pending", bank_link.status
    assert_requested :get, "#{Frame.api_base}/v1/bank_links/bl_1234567890abcdef", times: 1
  end
end
