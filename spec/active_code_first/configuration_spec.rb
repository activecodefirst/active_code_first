# frozen_string_literal: true

require "spec_helper"

RSpec.describe ActiveCodeFirst::Configuration do
  let(:config) { described_class.new }

  describe "#initialize" do
    it "sets default adapter to :active_record" do
      expect(config.default_adapter).to eq(:active_record)
    end

    it "initializes empty adapter_options" do
      expect(config.adapter_options).to eq({})
    end

    it "sets default migrations_path" do
      expect(config.migrations_path).to eq("db/active_code_first/migrate")
    end

    it "sets auto_migrate to false" do
      expect(config.auto_migrate).to eq(false)
    end
  end

  describe "#adapter_options_for" do
    it "returns options for a specific adapter" do
      config.adapter_options = { sequel: { database: "test.db" } }
      expect(config.adapter_options_for(:sequel)).to eq({ database: "test.db" })
    end

    it "returns empty hash for adapter without options" do
      expect(config.adapter_options_for(:unknown)).to eq({})
    end
  end

  describe "#log" do
    let(:logger) { double("logger") }

    before do
      config.logger = logger
    end

    it "logs info messages" do
      expect(logger).to receive(:info).with("test message")
      config.log("test message", level: :info)
    end

    it "logs debug messages" do
      expect(logger).to receive(:debug).with("test message")
      config.log("test message", level: :debug)
    end

    it "logs warn messages" do
      expect(logger).to receive(:warn).with("test message")
      config.log("test message", level: :warn)
    end

    it "logs error messages" do
      expect(logger).to receive(:error).with("test message")
      config.log("test message", level: :error)
    end

    it "does nothing when logger is nil" do
      config.logger = nil
      expect { config.log("test message") }.not_to raise_error
    end
  end
end
