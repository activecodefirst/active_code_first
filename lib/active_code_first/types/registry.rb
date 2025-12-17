# frozen_string_literal: true

module ActiveCodeFirst
  module Types
    class Registry
      class << self
        def types
          @types ||= {}
        end

        def register(name, type_class)
          types[name.to_sym] = type_class
        end

        def lookup(name)
          types[name.to_sym] || raise(TypeNotFoundError, "Type '#{name}' not found in registry")
        end

        def registered?(name)
          types.key?(name.to_sym)
        end

        def reset!
          @types = {}
          register_defaults
        end

        def register_defaults
          register(:string, ActiveCodeFirst::Types::String)
          register(:integer, ActiveCodeFirst::Types::Integer)
          register(:boolean, ActiveCodeFirst::Types::Boolean)
          register(:time, ActiveCodeFirst::Types::Time)
        end
      end

      # Initialize default types
      register_defaults
    end
  end
end
