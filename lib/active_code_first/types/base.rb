# frozen_string_literal: true

module ActiveCodeFirst
  module Types
    class Base
      attr_reader :options

      def initialize(**options)
        @options = options
      end

      # Validate that a value is of the correct type
      # @param value [Object] The value to validate
      # @return [Boolean] true if valid, false otherwise
      def validate(value)
        raise NotImplementedError, "Subclasses must implement #validate"
      end

      # Serialize a value for storage
      # @param value [Object] The value to serialize
      # @return [Object] The serialized value
      def serialize(value)
        value
      end

      # Deserialize a value from storage
      # @param value [Object] The value to deserialize
      # @return [Object] The deserialized value
      def deserialize(value)
        value
      end

      # Get the default value for this type
      # @return [Object] The default value
      def default
        @options[:default]
      end

      # Check if this type is required (not nullable)
      # @return [Boolean] true if required
      def required?
        @options[:required] == true
      end

      # Get the name of this type
      # @return [String] The type name
      def name
        self.class.name.split("::").last
      end
    end
  end
end
