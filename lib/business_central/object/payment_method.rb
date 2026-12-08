# frozen_string_literal: true

module BusinessCentral
  module Object
    # Dentally compatibility wrapper for singular `client.payment_method`.
    class PaymentMethod < Base
      OBJECT = 'paymentMethods'

      def initialize(client, **args)
        super(client, **args.merge(object_name: OBJECT))
      end
    end
  end
end
