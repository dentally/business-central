# frozen_string_literal: true

module BusinessCentral
  module Object
    module ObjectHelper
      using Refinements::Strings

      # Real methods (not only method_missing) so RSpec verifying doubles and
      # expect_any_instance_of(...).and_call_original resolve the Dentally API
      # surface instead of inventing sales_invoice_without_any_instance paths.
      DENTALLY_OBJECTS = %i[
        sales_invoice
        sales_invoice_line
        default_dimension
        customer
        item
        payment_term
        payment_method
        pdfDocument
      ].freeze

      DENTALLY_OBJECTS.each do |object_name|
        define_method(object_name) do |*args, **params|
          build_object(object_name, *args, **params)
        end
      end

      def method_missing(object_name, *args, **params)
        build_object(object_name, *args, **params)
      end

      def respond_to_missing?(_object_name, _include_all)
        true
      end

      private

      def build_object(object_name, *args, **params)
        params = normalize_object_params(args, params)

        if BusinessCentral::Object.const_defined?(object_name.to_s.to_class_sym)
          klass = BusinessCentral::Object.const_get(object_name.to_s.to_class_sym)
          klass.new(self, **params)
        else
          BusinessCentral::Object::Base.new(self, **params.merge(object_name: object_name))
        end
      end

      # Ruby 3 treats a single Hash as positional; callers and RSpec .with({...})
      # still pass that shape.
      def normalize_object_params(args, params)
        return params if args.empty?
        raise ArgumentError, "wrong number of arguments (given #{args.size + 1}, expected 0..1)" if args.size > 1
        raise ArgumentError, 'positional argument must be a Hash' unless args.first.is_a?(Hash)

        args.first.merge(params)
      end
    end
  end
end
