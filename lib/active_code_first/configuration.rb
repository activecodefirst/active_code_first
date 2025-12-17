# frozen_string_literal: true

module ActiveCodeFirst
  class Configuration
    attr_accessor :default_adapter, :adapter_options, :migrations_path, :auto_migrate, :logger

    def initialize
      @default_adapter = :active_record
      @adapter_options = {}
      @migrations_path = "db/active_code_first/migrate"
      @auto_migrate = false
      @logger = nil
    end

    def adapter_options_for(adapter_name)
      @adapter_options[adapter_name] || {}
    end

    def log(message, level: :info)
      return unless @logger

      case level
      when :debug
        @logger.debug(message)
      when :info
        @logger.info(message)
      when :warn
        @logger.warn(message)
      when :error
        @logger.error(message)
      end
    end
  end
end
