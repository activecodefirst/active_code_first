# frozen_string_literal: true

require "active_code_first"

# Example migration: Create users table with indices

class CreateUsers < ActiveCodeFirst::Migration::Base
  def up
    # Create the users table based on the User model
    create_table User

    # Add additional indices
    add_index User, :email, unique: true
    add_index User, [:email, :username]
  end

  def down
    # Remove indices first
    remove_index User, [:email, :username]
    remove_index User, :email

    # Drop the table
    drop_table User
  end
end

# Example migration: Add new column

class AddBioToUsers < ActiveCodeFirst::Migration::Base
  def up
    add_column User, :bio, :string
  end

  def down
    remove_column User, :bio
  end
end

# Example migration: Change column type

class ChangeUserAgeType < ActiveCodeFirst::Migration::Base
  def up
    change_column User, :age, :integer
  end

  def down
    change_column User, :age, :string
  end
end
