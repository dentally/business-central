# frozen_string_literal: true

require 'test_helper'

class BusinessCentral::Object::SalesInvoiceTest < Minitest::Test
  def setup
    @company_id = '123456'
    @client = BusinessCentral::Client.new(default_company_id: @company_id)
    @sales_invoice = @client.sales_invoice
  end

  def test_find_all_uses_plural_path
    stub_request(:get, %r{/companies\(#{@company_id}\)/salesInvoices$})
      .to_return(
        status: 200,
        body: {
          value: [
            {
              id: '1234',
              customerPurchaseOrderReference: 'C1'
            }
          ]
        }.to_json
      )

    response = @sales_invoice.find_all
    assert_equal 'C1', response.first[:customer_purchase_order_reference]
  end

  def test_microsoft_nav_post
    test_id = '0111245'
    stub_request(:post, %r{/salesInvoices\(#{test_id}\)/Microsoft\.NAV\.post$})
      .to_return(status: 204)

    assert @sales_invoice.microsoft_nav_post(test_id)
  end

  def test_microsoft_nav_cancel
    test_id = '0111245'
    stub_request(:post, %r{/salesInvoices\(#{test_id}\)/Microsoft\.NAV\.cancel$})
      .to_return(status: 204)

    assert @sales_invoice.microsoft_nav_cancel(test_id)
  end
end
