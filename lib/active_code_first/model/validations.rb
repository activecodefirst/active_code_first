# frozen_string_literal: true

module ActiveCodeFirst
  module Model
    module Validations
      def self.included(base)
        base.extend(ClassMethods)
        base.class_eval do
          @validations_schema = {}
        end
      end

      module ClassMethods
        def validates(attribute, **rules)
          @validations_schema ||= {}
          @validations_schema[attribute.to_sym] ||= []
          @validations_schema[attribute.to_sym] << rules
        end

        def validations_schema
          @validations_schema || {}
        end
      end

      def valid?
        errors.empty?
      end

      def errors
        @errors ||= []
        @errors.clear

        self.class.validations_schema.each do |attribute, rules_list|
          value = send(attribute)
          
          rules_list.each do |rules|
            # Presence validation
            if rules[:presence] && (value.nil? || (value.respond_to?(:empty?) && value.empty?))
              @errors << "#{attribute} is required"
            end

            # Uniqueness validation (placeholder - needs adapter support)
            if rules[:uniqueness] && value
              # This would need to query the database through the adapter
              # @errors << "#{attribute} must be unique"
            end

            # Numericality validation
            if rules[:numericality] && value
              if rules[:numericality][:greater_than] && value <= rules[:numericality][:greater_than]
                @errors << "#{attribute} must be greater than #{rules[:numericality][:greater_than]}"
              end
              if rules[:numericality][:less_than] && value >= rules[:numericality][:less_than]
                @errors << "#{attribute} must be less than #{rules[:numericality][:less_than]}"
              end
            end

            # Length validation
            if rules[:length] && value.respond_to?(:length)
              if rules[:length][:minimum] && value.length < rules[:length][:minimum]
                @errors << "#{attribute} is too short (minimum is #{rules[:length][:minimum]} characters)"
              end
              if rules[:length][:maximum] && value.length > rules[:length][:maximum]
                @errors << "#{attribute} is too long (maximum is #{rules[:length][:maximum]} characters)"
              end
            end

            # Format validation
            if rules[:format] && value
              unless value.match?(rules[:format])
                @errors << "#{attribute} is invalid"
              end
            end
          end
        end

        @errors
      end

      def validate!
        raise ValidationError, errors.join(", ") unless valid?
      end
    end
  end
end
