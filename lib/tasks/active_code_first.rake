# frozen_string_literal: true

namespace :active_code_first do
  desc "Run pending migrations"
  task :migrate do
    require "active_code_first"
    
    adapter_name = ENV["ADAPTER"] || ActiveCodeFirst.configuration.default_adapter
    adapter = ActiveCodeFirst::Adapter::Registry.create(adapter_name)
    runner = ActiveCodeFirst::Migration::Runner.new(adapter)
    
    puts "Running migrations with #{adapter_name} adapter..."
    runner.migrate
    puts "Migrations complete!"
  end

  desc "Rollback the last migration"
  task :rollback do
    require "active_code_first"
    
    steps = (ENV["STEP"] || 1).to_i
    adapter_name = ENV["ADAPTER"] || ActiveCodeFirst.configuration.default_adapter
    adapter = ActiveCodeFirst::Adapter::Registry.create(adapter_name)
    runner = ActiveCodeFirst::Migration::Runner.new(adapter)
    
    puts "Rolling back #{steps} migration(s) with #{adapter_name} adapter..."
    runner.rollback(steps: steps)
    puts "Rollback complete!"
  end

  desc "Show migration status"
  task :status do
    require "active_code_first"
    
    adapter_name = ENV["ADAPTER"] || ActiveCodeFirst.configuration.default_adapter
    adapter = ActiveCodeFirst::Adapter::Registry.create(adapter_name)
    runner = ActiveCodeFirst::Migration::Runner.new(adapter)
    
    puts "Migration Status:"
    puts "-" * 50
    
    all = runner.all_migrations
    completed = runner.completed_migrations
    pending = runner.pending_migrations
    
    puts "Total migrations: #{all.count}"
    puts "Completed: #{completed.count}"
    puts "Pending: #{pending.count}"
    
    if pending.any?
      puts "\nPending migrations:"
      pending.each { |m| puts "  - #{File.basename(m)}" }
    end
  end
end
