# frozen_string_literal: true

require "active_code_first"

# Example: Define a User model with ActiveCodeFirst

class User
  include ActiveCodeFirst::Model

  # Specify adapter (optional, uses configured default)
  adapter :active_record

  # Define attributes with types
  attribute :id, :integer, primary_key: true
  attribute :email, :string, index: true
  attribute :username, :string, index: true
  attribute :name, :string
  attribute :age, :integer
  attribute :active, :boolean, default: true
  attribute :bio, :string
  attribute :created_at, :time
  attribute :updated_at, :time

  # Define composite indices
  index :email_username, [:email, :username], unique: true

  # Add validations
  validates :email, presence: true, format: /@/
  validates :username, presence: true, length: { minimum: 3, maximum: 20 }
  validates :age, numericality: { greater_than: 0, less_than: 150 }
  validates :name, length: { minimum: 2, maximum: 100 }
end

# Usage examples
if __FILE__ == $PROGRAM_NAME
  # Create a new user
  user = User.new(
    email: "john.doe@example.com",
    username: "johndoe",
    name: "John Doe",
    age: 30,
    bio: "Software developer and Ruby enthusiast"
  )

  # Check if valid
  if user.valid?
    puts "User is valid!"
    puts "Attributes: #{user.to_h}"
  else
    puts "User is invalid:"
    user.errors.each { |error| puts "  - #{error}" }
  end

  # Access attributes
  puts "\nUser details:"
  puts "  Email: #{user.email}"
  puts "  Username: #{user.username}"
  puts "  Name: #{user.name}"
  puts "  Age: #{user.age}"
  puts "  Active: #{user.active}"

  # Try invalid user
  puts "\nTrying invalid user..."
  invalid_user = User.new(
    email: "invalid-email",
    username: "ab",  # too short
    age: -5          # negative
  )

  unless invalid_user.valid?
    puts "Validation errors:"
    invalid_user.errors.each { |error| puts "  - #{error}" }
  end
end
