# frozen_string_literal: true

require 'test_helper'

class BusinessCentral::Object::PdfDocumentTest < Minitest::Test
  def setup
    @company_id = '123456'
    @parent_id = 'inv-1'
    @client = BusinessCentral::Client.new(default_company_id: @company_id)
    @pdf_document = @client.pdfDocument(parent_id: @parent_id)
  end

  def test_get_pdf
    pdf_body = "%PDF-1.5\r\n4 0 obj\r\n"
    stub_request(
      :get,
      %r{/companies\(#{@company_id}\)/salesInvoices\(#{@parent_id}\)/pdfDocument\(#{@parent_id}\)/content$}
    ).to_return(
      headers: { 'Content-Type' => 'application/octet-stream' },
      status: 200,
      body: pdf_body
    )

    assert_equal pdf_body, @pdf_document.get_pdf
  end

  def test_invalid_parent
    assert_raises(BusinessCentral::InvalidArgumentException) do
      @client.pdfDocument(parent: 'notValid', parent_id: @parent_id)
    end
  end
end
