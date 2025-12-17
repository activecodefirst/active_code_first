# frozen_string_literal: true

module ActiveCodeFirst
  module Model
    module Attributes
      def self.included(base)
        base.extend(ClassMethods)
        base.class_eval do
          @attributes_schema = {}
        end
      end

      module ClassMethods
        def attribute(name, type, **options)
          @attributes_schema ||= {}
          
          # Resolve type
          type_instance = if type.is_a?(Class) && type < Types::Base
            type.new(**options)
          elsif type.is_a?(Symbol)
            Types::Registry.lookup(type).new(**options)
          else
            raise InvalidAttributeError, "Invalid type: #{type}"
          end

          @attributes_schema[name.to_sym] = {
            name: name.to_sym,
            type: type_instance,
            options: options
          }

          # Define getter
          define_method(name) do
            instance_variable_get("@#{name}")
          end

          # Define setter
          define_method("#{name}=") do |value|
            unless type_instance.validate(value)
              raise ValidationError, "Invalid value for #{name}: #{value.inspect}"
            end
            instance_variable_set("@#{name}", value)
          end
        end

        def attributes_schema
          @attributes_schema || {}
        end
      end
    end
  end
end
