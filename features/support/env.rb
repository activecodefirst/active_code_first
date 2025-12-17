# frozen_string_literal: true

require "active_code_first"

# Reset configuration before each scenario
Before do
  ActiveCodeFirst.reset_configuration!
end
