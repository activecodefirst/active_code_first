# frozen_string_literal: true

module ActiveCodeFirst
  module Types
    class Boolean < Base
      def validate(value)
        return true if value.nil? && !required?
        value.is_a?(TrueClass) || value.is_a?(FalseClass)
      end

      def serialize(value)
        return nil if value.nil?
        !!value
      end

      def deserialize(value)
        return nil if value.nil?
        case value
        when true, 1, "1", "t", "true", "TRUE", "yes", "YES"
          true
        when false, 0, "0", "f", "false", "FALSE", "no", "NO"
          false
        else
          !!value
        end
      end

      def default
        @options[:default] || false
      end
    end
  end
end
