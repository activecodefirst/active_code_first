# frozen_string_literal: true

module ActiveCodeFirst
  module Types
    class Integer < Base
      def validate(value)
        return true if value.nil? && !required?
        value.is_a?(::Integer)
      end

      def serialize(value)
        return nil if value.nil?
        value.to_i
      end

      def deserialize(value)
        return nil if value.nil?
        value.to_i
      end

      def default
        @options[:default] || 0
      end
    end
  end
end
