# frozen_string_literal: true

module ActiveCodeFirst
  module Adapter
    class Registry
      class << self
        def adapters
          @adapters ||= {}
        end

        def register(name, adapter_class)
          adapters[name.to_sym] = adapter_class
        end

        def lookup(name)
          adapters[name.to_sym] || raise(AdapterNotFoundError, "Adapter '#{name}' not found in registry")
        end

        def registered?(name)
          adapters.key?(name.to_sym)
        end

        def reset!
          @adapters = {}
        end

        def create(name, **options)
          adapter_class = lookup(name)
          adapter_class.new(**options)
        end
      end
    end
  end
end
