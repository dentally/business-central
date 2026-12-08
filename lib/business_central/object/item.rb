# frozen_string_literal: true

module BusinessCentral
  module Object
    # Dentally compatibility wrapper for singular `client.item`.
    class Item < Base
      OBJECT = 'items'

      def initialize(client, **args)
        super(client, **args.merge(object_name: OBJECT))
      end
    end
  end
end
