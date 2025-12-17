# ActiveCodeFirst

A unified "Code First" approach for defining data models across multiple Ruby ORMs. Inspired by [Redcord](https://github.com/chanzuckerberg/redcord)'s explicit schema definition and following a plugin architecture pattern similar to [ActiveDataFlow](https://github.com/activedataflow/active_data_flow).

## Overview

ActiveCodeFirst allows you to define your data models once using a clean, expressive DSL, and use them with different ORMs through adapter gems. This approach provides:

- **Consistency**: Define models the same way regardless of the underlying ORM
- **Type Safety**: Built-in type system with validation
- **Flexibility**: Switch between ORMs without rewriting model definitions
- **Explicitness**: All schema information is in your model code
- **Migration Support**: Framework for managing schema changes

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'active_code_first'
```

And then execute:

```bash
bundle install
```

Or install it yourself as:

```bash
gem install active_code_first
```

## Quick Start

### Define a Model

```ruby
class User
  include ActiveCodeFirst::Model
  
  # Specify adapter (optional, uses configured default)
  adapter :active_record
  
  # Define attributes with types
  attribute :id, :integer, primary_key: true
  attribute :email, :string, index: true
  attribute :name, :string
  attribute :age, :integer
  attribute :active, :boolean, default: true
  attribute :created_at, :time
  attribute :updated_at, :time
  
  # Define composite indices
  index :email_name, [:email, :name]
  
  # Add validations
  validates :email, presence: true, format: /@/
  validates :age, numericality: { greater_than: 0 }
end
```

### Create Instances

```ruby
user = User.new(
  email: "john@example.com",
  name: "John Doe",
  age: 30
)

# Access attributes
puts user.email  # => "john@example.com"
puts user.name   # => "John Doe"

# Validate
user.valid?      # => true
user.errors      # => []

# Convert to hash
user.to_h        # => { email: "john@example.com", name: "John Doe", ... }
```

## Configuration

Configure ActiveCodeFirst in an initializer or at the start of your application:

```ruby
ActiveCodeFirst.configure do |config|
  # Default adapter (default: :active_record)
  config.default_adapter = :active_record
  
  # Adapter-specific configuration
  config.adapter_options = {
    active_record: {
      # ActiveRecord-specific options
    },
    sequel: {
      # Sequel-specific options
    }
  }
  
  # Migration path
  config.migrations_path = "db/active_code_first/migrate"
  
  # Enable/disable automatic migrations
  config.auto_migrate = false
  
  # Logger
  config.logger = Logger.new(STDOUT)
end
```

## Type System

ActiveCodeFirst includes a built-in type system:

| Type | Ruby Class | Description |
|------|------------|-------------|
| `:string` | `String` | Text data |
| `:integer` | `Integer` | Whole numbers |
| `:boolean` | `TrueClass`, `FalseClass` | True/false values |
| `:time` | `Time`, `DateTime`, `Date` | Timestamps and dates |

### Custom Types

You can register custom types:

```ruby
class EmailType < ActiveCodeFirst::Types::Base
  def validate(value)
    return true if value.nil? && !required?
    value.is_a?(String) && value.match?(/@/)
  end
end

ActiveCodeFirst::Types::Registry.register(:email, EmailType)

# Use in models
class User
  include ActiveCodeFirst::Model
  attribute :email, :email
end
```

## Indices

### Attribute Indices

```ruby
class User
  include ActiveCodeFirst::Model
  attribute :email, :string, index: true
end
```

### Composite Indices

```ruby
class User
  include ActiveCodeFirst::Model
  attribute :email, :string
  attribute :name, :string
  
  index :email_name, [:email, :name]
  index :unique_email, [:email], unique: true
end
```

## Validations

ActiveCodeFirst provides built-in validation support:

```ruby
class User
  include ActiveCodeFirst::Model
  
  attribute :email, :string
  attribute :age, :integer
  attribute :name, :string
  
  validates :email, presence: true, format: /@/
  validates :age, numericality: { greater_than: 0, less_than: 120 }
  validates :name, length: { minimum: 2, maximum: 50 }
end

user = User.new(email: "invalid", age: -5)
user.valid?  # => false
user.errors  # => ["email is invalid", "age must be greater than 0"]
```

## Migrations

Create a migration:

```ruby
# db/active_code_first/migrate/20231201000000_create_users.rb
class CreateUsers < ActiveCodeFirst::Migration::Base
  def up
    create_table User
    add_index User, :email
  end
  
  def down
    drop_table User
  end
end
```

Run migrations:

```bash
rake active_code_first:migrate
```

Rollback:

```bash
rake active_code_first:rollback STEP=1
```

Check status:

```bash
rake active_code_first:status
```

## Plugin Architecture

ActiveCodeFirst follows a plugin-based architecture. The core gem provides abstract interfaces, and adapter gems provide ORM-specific implementations.

### Available Adapters

- **active_code_first-activerecord** - ActiveRecord adapter (coming soon)
- **active_code_first-sequel** - Sequel adapter (coming soon)
- **active_code_first-data_mapper** - DataMapper adapter (coming soon)

### Creating an Adapter

To create an adapter for a new ORM:

1. Create a new gem (e.g., `active_code_first-myorm`)
2. Depend on `active_code_first`
3. Implement `ActiveCodeFirst::Adapter::Base`
4. Register your adapter

```ruby
module ActiveCodeFirst
  module Adapter
    class MyORMAdapter < Base
      def create_table(model_class)
        # Implement table creation
      end
      
      def add_index(model_class, column_names, **options)
        # Implement index creation
      end
      
      def map_type(type)
        # Map ActiveCodeFirst types to ORM types
        case type
        when :string then :varchar
        when :integer then :int
        # ...
        end
      end
      
      # Implement other abstract methods...
    end
  end
end

# Register the adapter
ActiveCodeFirst::Adapter::Registry.register(:myorm, ActiveCodeFirst::Adapter::MyORMAdapter)
```

## Architecture

```
ActiveCodeFirst (Core Gem)
├── Types System
│   ├── String, Integer, Boolean, Time
│   └── Custom Type Support
├── Model DSL
│   ├── Attribute Definition
│   ├── Index Definition
│   └── Validation Support
├── Adapter Interface
│   ├── Abstract Base Class
│   └── Registry
└── Migration Framework
    ├── Base Migration Class
    └── Runner

Adapter Gems (Plugins)
├── active_code_first-activerecord
├── active_code_first-sequel
└── active_code_first-data_mapper
```

## Comparison with Other Approaches

### vs. Traditional ActiveRecord

**ActiveRecord:**
```ruby
# Schema in migration
class CreateUsers < ActiveRecord::Migration
  def change
    create_table :users do |t|
      t.string :email
      t.integer :age
      t.timestamps
    end
  end
end

# Model
class User < ApplicationRecord
  validates :email, presence: true
end
```

**ActiveCodeFirst:**
```ruby
# Everything in model
class User
  include ActiveCodeFirst::Model
  
  attribute :email, :string, index: true
  attribute :age, :integer
  attribute :created_at, :time
  attribute :updated_at, :time
  
  validates :email, presence: true
end
```

### vs. Redcord

ActiveCodeFirst is inspired by Redcord but designed to work with multiple ORMs, not just Redis. The DSL is similar, but ActiveCodeFirst provides a plugin architecture for different backends.

## Development

After checking out the repo, run:

```bash
bundle install
```

Run tests:

```bash
rake spec
```

Run Cucumber features:

```bash
rake cucumber
```

Run all tests:

```bash
rake
```

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/yourusername/active_code_first.

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Credits

- Inspired by [Redcord](https://github.com/chanzuckerberg/redcord) by Chan Zuckerberg Initiative
- Plugin architecture pattern from [ActiveDataFlow](https://github.com/activedataflow/active_data_flow)
- Built with ❤️ for the Ruby community
