# frozen_string_literal: true

module ActiveCodeFirst
  # Base error class for all ActiveCodeFirst errors
  class Error < StandardError; end

  # Raised when an adapter is not found or not registered
  class AdapterNotFoundError < Error; end

  # Raised when a type is not found or not registered
  class TypeNotFoundError < Error; end

  # Raised when an attribute is invalid
  class InvalidAttributeError < Error; end

  # Raised when a migration fails
  class MigrationError < Error; end

  # Raised when configuration is invalid
  class ConfigurationError < Error; end

  # Raised when a method is not implemented by a subclass
  class NotImplementedError < Error; end

  # Raised when validation fails
  class ValidationError < Error; end
end
