# frozen_string_literal: true

require 'test_helper'

class BusinessCentral::Object::ObjectHelperTest < Minitest::Test
  def setup
    @company_id = '123456'
    @client = BusinessCentral::Client.new(default_company_id: @company_id)
  end

  def test_sales_invoice_is_a_real_method
    assert_includes BusinessCentral::Client.instance_methods(false) +
                    BusinessCentral::Object::ObjectHelper.instance_methods(false),
                    :sales_invoice
  end

  def test_positional_hash_args_are_accepted
    dimension = @client.default_dimension({ parent: 'customers', parent_id: 'cust-1' })
    assert_instance_of BusinessCentral::Object::DefaultDimension, dimension
  end

  def test_keyword_args_are_accepted
    dimension = @client.default_dimension(parent: 'customers', parent_id: 'cust-1')
    assert_instance_of BusinessCentral::Object::DefaultDimension, dimension
  end
end
