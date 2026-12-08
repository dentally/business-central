# frozen_string_literal: true

module BusinessCentral
  module Object
    # Dentally compatibility wrapper: singular `client.sales_invoice` API with
    # Microsoft.NAV post/cancel actions used by invoice poster/canceller.
    class SalesInvoice < Base
      OBJECT = 'salesInvoices'

      def initialize(client, **args)
        super(client, **args.merge(object_name: OBJECT))
      end
    end
  end
end
