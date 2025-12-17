# frozen_string_literal: true

require "time"

module ActiveCodeFirst
  module Types
    class Time < Base
      def validate(value)
        return true if value.nil? && !required?
        value.is_a?(::Time) || value.is_a?(::DateTime) || value.is_a?(::Date)
      end

      def serialize(value)
        return nil if value.nil?
        case value
        when ::Time, ::DateTime
          value.iso8601
        when ::Date
          value.to_time.iso8601
        when ::String
          ::Time.parse(value).iso8601
        else
          value.to_s
        end
      end

      def deserialize(value)
        return nil if value.nil?
        case value
        when ::Time, ::DateTime
          value
        when ::String
          ::Time.parse(value)
        else
          ::Time.at(value)
        end
      rescue ArgumentError
        nil
      end

      def default
        @options[:default]
      end
    end
  end
end
