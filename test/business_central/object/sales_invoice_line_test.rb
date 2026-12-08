# frozen_string_literal: true

require 'test_helper'

class BusinessCentral::Object::SalesInvoiceLineTest < Minitest::Test
  def setup
    @company_id = '123456'
    @parent_id = 'inv-1'
    @client = BusinessCentral::Client.new(default_company_id: @company_id)
  end

  def test_create_under_parent_invoice
    stub_request(
      :post,
      %r{/companies\(#{@company_id}\)/salesInvoices\(#{@parent_id}\)/salesInvoiceLines$}
    ).to_return(
      status: 200,
      body: {
        id: 'line-1',
        description: 'Exam'
      }.to_json
    )

    response = @client.sales_invoice_line(parent_id: @parent_id).create(description: 'Exam')
    assert_equal 'Exam', response[:description]
  end

  def test_invalid_parent
    assert_raises(BusinessCentral::InvalidArgumentException) do
      @client.sales_invoice_line(parent: 'notValid', parent_id: @parent_id)
    end
  end
end
