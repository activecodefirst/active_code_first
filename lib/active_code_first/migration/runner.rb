# frozen_string_literal: true

module ActiveCodeFirst
  module Migration
    class Runner
      attr_reader :migrations_path, :adapter

      def initialize(adapter, migrations_path: nil)
        @adapter = adapter
        @migrations_path = migrations_path || ActiveCodeFirst.configuration.migrations_path
      end

      # Run all pending migrations
      def migrate
        pending_migrations.each do |migration_file|
          run_migration(migration_file, :up)
        end
      end

      # Rollback the last migration
      def rollback(steps: 1)
        completed_migrations.reverse.take(steps).each do |migration_file|
          run_migration(migration_file, :down)
        end
      end

      # Get list of pending migrations
      def pending_migrations
        all_migrations - completed_migrations
      end

      # Get list of completed migrations
      def completed_migrations
        # This would need to be stored somewhere (e.g., in a schema_migrations table)
        # For now, return empty array
        []
      end

      # Get all migration files
      def all_migrations
        return [] unless File.directory?(migrations_path)
        
        Dir.glob(File.join(migrations_path, "*.rb")).sort
      end

      private

      def run_migration(migration_file, direction)
        require migration_file
        
        # Extract class name from file
        class_name = File.basename(migration_file, ".rb").split("_")[1..-1].map(&:capitalize).join
        migration_class = Object.const_get(class_name)
        
        migration = migration_class.new(adapter)
        
        ActiveCodeFirst.configuration.log("Running migration: #{class_name} (#{direction})")
        
        case direction
        when :up
          migration.up
        when :down
          migration.down
        else
          raise MigrationError, "Invalid migration direction: #{direction}"
        end
        
        ActiveCodeFirst.configuration.log("Completed migration: #{class_name}")
      rescue => e
        raise MigrationError, "Migration failed: #{e.message}"
      end
    end
  end
end
