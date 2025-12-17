# frozen_string_literal: true

module ActiveCodeFirst
  module Adapter
    class Base
      attr_reader :options

      def initialize(**options)
        @options = options
      end

      # Create a table for the given model class
      # @param model_class [Class] The model class
      def create_table(model_class)
        raise NotImplementedError, "Subclasses must implement #create_table"
      end

      # Drop the table for the given model class
      # @param model_class [Class] The model class
      def drop_table(model_class)
        raise NotImplementedError, "Subclasses must implement #drop_table"
      end

      # Check if a table exists for the given model class
      # @param model_class [Class] The model class
      # @return [Boolean] true if the table exists
      def table_exists?(model_class)
        raise NotImplementedError, "Subclasses must implement #table_exists?"
      end

      # Add a column to the table
      # @param model_class [Class] The model class
      # @param name [Symbol] The column name
      # @param type [Symbol] The column type
      # @param options [Hash] Additional options
      def add_column(model_class, name, type, **options)
        raise NotImplementedError, "Subclasses must implement #add_column"
      end

      # Remove a column from the table
      # @param model_class [Class] The model class
      # @param name [Symbol] The column name
      def remove_column(model_class, name)
        raise NotImplementedError, "Subclasses must implement #remove_column"
      end

      # Change a column in the table
      # @param model_class [Class] The model class
      # @param name [Symbol] The column name
      # @param type [Symbol] The new column type
      # @param options [Hash] Additional options
      def change_column(model_class, name, type, **options)
        raise NotImplementedError, "Subclasses must implement #change_column"
      end

      # Add an index to the table
      # @param model_class [Class] The model class
      # @param column_names [Array<Symbol>, Symbol] The column name(s)
      # @param options [Hash] Additional options (e.g., unique: true, name: "index_name")
      def add_index(model_class, column_names, **options)
        raise NotImplementedError, "Subclasses must implement #add_index"
      end

      # Remove an index from the table
      # @param model_class [Class] The model class
      # @param column_names [Array<Symbol>, Symbol] The column name(s)
      def remove_index(model_class, column_names)
        raise NotImplementedError, "Subclasses must implement #remove_index"
      end

      # Map an ActiveCodeFirst type to the adapter's native type
      # @param type [Symbol] The ActiveCodeFirst type
      # @return [Symbol] The adapter's native type
      def map_type(type)
        raise NotImplementedError, "Subclasses must implement #map_type"
      end

      # Get the table name for a model class
      # @param model_class [Class] The model class
      # @return [String] The table name
      def table_name(model_class)
        model_class.table_name
      end

      # Serialize to JSON
      def as_json(*_args)
        @options.merge("class_name" => self.class.name)
      end

      # Deserialize from JSON
      def self.from_json(data)
        data = data.symbolize_keys if data.respond_to?(:symbolize_keys)
        data.delete(:class_name)
        new(**data)
      end
    end
  end
end
