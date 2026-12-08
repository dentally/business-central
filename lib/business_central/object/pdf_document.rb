# frozen_string_literal: true

module BusinessCentral
  module Object
    # Dentally PDF retrieval for sales invoices (`client.pdfDocument(parent_id:).get_pdf`).
    class PdfDocument < Base
      OBJECT = 'pdfDocument'
      OBJECT_PARENTS = %w[salesInvoices].freeze

      def initialize(client, parent: 'salesInvoices', parent_id:, **args)
        unless OBJECT_PARENTS.map(&:downcase).include?(parent.downcase)
          raise InvalidArgumentException, "parents allowed: #{OBJECT_PARENTS.join(', ')}"
        end

        @parent_id = parent_id
        company_id = args.fetch(:company_id, client.default_company_id)
        object_path = [
          { path: 'companies', id: company_id },
          { path: parent, id: parent_id },
          { path: OBJECT, id: parent_id }
        ]
        super(client, **args.merge(object_path: object_path))
      end

      def get_pdf
        url = "#{build_url}/content"
        Request.call(:get, @client, url, etag: '', params: {}) do |request|
          request['Accept'] = 'application/octet-stream'
        end
      end
    end
  end
end
