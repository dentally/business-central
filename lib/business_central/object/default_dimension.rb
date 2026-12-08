# frozen_string_literal: true

module BusinessCentral
  module Object
    # Dentally compatibility wrapper for
    # `client.default_dimension(parent:, parent_id:)`.
    class DefaultDimension < Base
      OBJECT = 'defaultDimensions'
      OBJECT_PARENTS = %w[items customers vendors employees].freeze

      def initialize(client, parent:, parent_id:, **args)
        unless OBJECT_PARENTS.map(&:downcase).include?(parent.downcase)
          raise InvalidArgumentException, "parents allowed: #{OBJECT_PARENTS.join(', ')}"
        end

        @parent_id = parent_id
        company_id = args.fetch(:company_id, client.default_company_id)
        object_path = [
          { path: 'companies', id: company_id },
          { path: parent, id: parent_id },
          { path: OBJECT, id: args.fetch(:id, nil) }
        ]
        super(client, **args.merge(object_path: object_path))
      end

      def create(params = {})
        super(params.merge(parent_id: @parent_id))
      end
    end
  end
end
