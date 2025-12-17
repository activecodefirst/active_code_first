# frozen_string_literal: true

require_relative "active_code_first/version"
require_relative "active_code_first/errors"
require_relative "active_code_first/configuration"
require_relative "active_code_first/types"
require_relative "active_code_first/adapter"
require_relative "active_code_first/model"
require_relative "active_code_first/migration"

module ActiveCodeFirst
  class << self
    attr_writer :configuration

    def configuration
      @configuration ||= Configuration.new
    end

    def configure
      yield(configuration)
    end

    def reset_configuration!
      @configuration = Configuration.new
    end
  end
end
