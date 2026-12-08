# frozen_string_literal: true

module BusinessCentral
  module Object
    # Dentally compatibility wrapper for `client.sales_invoice_line(parent_id:)`.
    class SalesInvoiceLine < Base
      OBJECT = 'salesInvoiceLines'
      OBJECT_PARENTS = %w[salesInvoices].freeze

      def initialize(client, parent: 'salesInvoices', parent_id:, **args)
        unless OBJECT_PARENTS.map(&:downcase).include?(parent.downcase)
          raise InvalidArgumentException, "parents allowed: #{OBJECT_PARENTS.join(', ')}"
        end

        company_id = args.fetch(:company_id, client.default_company_id)
        object_path = [
          { path: 'companies', id: company_id },
          { path: parent, id: parent_id },
          { path: OBJECT, id: args.fetch(:id, nil) }
        ]
        super(client, **args.merge(object_path: object_path))
      end
    end
  end
end
