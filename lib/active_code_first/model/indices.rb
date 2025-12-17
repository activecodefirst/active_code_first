# frozen_string_literal: true

module ActiveCodeFirst
  module Model
    module Indices
      def self.included(base)
        base.extend(ClassMethods)
        base.class_eval do
          @indices_schema = {}
        end
      end

      module ClassMethods
        def index(name, columns = nil, **options)
          @indices_schema ||= {}
          
          # If columns is nil, assume name is the column name
          if columns.nil?
            columns = [name]
            name = "index_#{table_name}_on_#{name}".to_sym
          end

          # Ensure columns is an array
          columns = Array(columns)

          @indices_schema[name.to_sym] = {
            name: name.to_sym,
            columns: columns.map(&:to_sym),
            options: options
          }
        end

        def indices_schema
          @indices_schema || {}
        end

        # Get indices defined on attributes (via index: true option)
        def attribute_indices
          attributes_schema.select { |_, schema| schema[:options][:index] }.keys
        end

        # Get all indices (explicit + attribute indices)
        def all_indices
          explicit = indices_schema.values
          implicit = attribute_indices.map do |attr|
            {
              name: "index_#{table_name}_on_#{attr}".to_sym,
              columns: [attr],
              options: {}
            }
          end
          explicit + implicit
        end
      end
    end
  end
end
