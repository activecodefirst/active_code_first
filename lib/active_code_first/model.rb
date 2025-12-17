# frozen_string_literal: true

require_relative "model/base"
require_relative "model/attributes"
require_relative "model/indices"
require_relative "model/validations"

module ActiveCodeFirst
  module Model
    def self.included(base)
      base.extend(ClassMethods)
      base.include(InstanceMethods)
      base.include(Attributes)
      base.include(Indices)
      base.include(Validations)
    end

    module ClassMethods
      attr_accessor :adapter_name, :attributes_schema, :indices_schema, :validations_schema

      def adapter(name = nil)
        if name
          @adapter_name = name.to_sym
        else
          @adapter_name || ActiveCodeFirst.configuration.default_adapter
        end
      end

      def get_adapter
        adapter_options = ActiveCodeFirst.configuration.adapter_options_for(adapter)
        Adapter::Registry.create(adapter, **adapter_options)
      end

      def table_name
        @table_name ||= "#{name.split('::').last.downcase}s"
      end

      def table_name=(name)
        @table_name = name
      end
    end

    module InstanceMethods
      def initialize(**attributes)
        self.class.attributes_schema.each do |name, schema|
          value = attributes[name] || attributes[name.to_s] || schema[:type].default
          instance_variable_set("@#{name}", value)
        end
      end

      def attributes
        self.class.attributes_schema.keys.each_with_object({}) do |name, hash|
          hash[name] = instance_variable_get("@#{name}")
        end
      end

      def to_h
        attributes
      end

      def as_json(*_args)
        attributes
      end
    end
  end
end
