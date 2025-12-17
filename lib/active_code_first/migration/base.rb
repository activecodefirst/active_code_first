# frozen_string_literal: true

module ActiveCodeFirst
  module Migration
    class Base
      attr_reader :adapter

      def initialize(adapter = nil)
        @adapter = adapter
      end

      # Override in subclasses to define migration up
      def up
        raise NotImplementedError, "Subclasses must implement #up"
      end

      # Override in subclasses to define migration down
      def down
        raise NotImplementedError, "Subclasses must implement #down"
      end

      # Create a table for a model
      def create_table(model_class)
        adapter.create_table(model_class)
      end

      # Drop a table for a model
      def drop_table(model_class)
        adapter.drop_table(model_class)
      end

      # Add a column to a model's table
      def add_column(model_class, name, type, **options)
        adapter.add_column(model_class, name, type, **options)
      end

      # Remove a column from a model's table
      def remove_column(model_class, name)
        adapter.remove_column(model_class, name)
      end

      # Change a column in a model's table
      def change_column(model_class, name, type, **options)
        adapter.change_column(model_class, name, type, **options)
      end

      # Add an index to a model's table
      def add_index(model_class, column_names, **options)
        adapter.add_index(model_class, column_names, **options)
      end

      # Remove an index from a model's table
      def remove_index(model_class, column_names)
        adapter.remove_index(model_class, column_names)
      end

      # Get the version from the class name
      def version
        self.class.name.match(/(\d+)/).to_a.first
      end
    end
  end
end
