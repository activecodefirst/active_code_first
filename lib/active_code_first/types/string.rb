# frozen_string_literal: true

module ActiveCodeFirst
  module Types
    class String < Base
      def validate(value)
        return true if value.nil? && !required?
        value.is_a?(::String)
      end

      def serialize(value)
        return nil if value.nil?
        value.to_s
      end

      def deserialize(value)
        return nil if value.nil?
        value.to_s
      end

      def default
        @options[:default] || ""
      end
    end
  end
end
