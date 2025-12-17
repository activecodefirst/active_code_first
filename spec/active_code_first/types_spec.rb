# frozen_string_literal: true

require "spec_helper"

RSpec.describe ActiveCodeFirst::Types do
  describe "String" do
    let(:type) { ActiveCodeFirst::Types::String.new }

    it "validates string values" do
      expect(type.validate("test")).to be true
    end

    it "validates nil when not required" do
      expect(type.validate(nil)).to be true
    end

    it "rejects non-string values" do
      expect(type.validate(123)).to be false
    end

    it "serializes values to string" do
      expect(type.serialize(123)).to eq("123")
    end

    it "deserializes values to string" do
      expect(type.deserialize(123)).to eq("123")
    end
  end

  describe "Integer" do
    let(:type) { ActiveCodeFirst::Types::Integer.new }

    it "validates integer values" do
      expect(type.validate(123)).to be true
    end

    it "validates nil when not required" do
      expect(type.validate(nil)).to be true
    end

    it "rejects non-integer values" do
      expect(type.validate("test")).to be false
    end

    it "serializes values to integer" do
      expect(type.serialize("123")).to eq(123)
    end

    it "deserializes values to integer" do
      expect(type.deserialize("123")).to eq(123)
    end
  end

  describe "Boolean" do
    let(:type) { ActiveCodeFirst::Types::Boolean.new }

    it "validates true" do
      expect(type.validate(true)).to be true
    end

    it "validates false" do
      expect(type.validate(false)).to be true
    end

    it "validates nil when not required" do
      expect(type.validate(nil)).to be true
    end

    it "rejects non-boolean values" do
      expect(type.validate("test")).to be false
    end

    it "deserializes truthy strings" do
      expect(type.deserialize("true")).to be true
      expect(type.deserialize("1")).to be true
      expect(type.deserialize("yes")).to be true
    end

    it "deserializes falsy strings" do
      expect(type.deserialize("false")).to be false
      expect(type.deserialize("0")).to be false
      expect(type.deserialize("no")).to be false
    end
  end

  describe "Time" do
    let(:type) { ActiveCodeFirst::Types::Time.new }
    let(:time) { Time.now }

    it "validates Time values" do
      expect(type.validate(time)).to be true
    end

    it "validates DateTime values" do
      expect(type.validate(DateTime.now)).to be true
    end

    it "validates Date values" do
      expect(type.validate(Date.today)).to be true
    end

    it "validates nil when not required" do
      expect(type.validate(nil)).to be true
    end

    it "rejects non-time values" do
      expect(type.validate("not a time")).to be false
    end

    it "serializes Time to ISO8601" do
      expect(type.serialize(time)).to eq(time.iso8601)
    end

    it "deserializes ISO8601 string to Time" do
      iso_string = time.iso8601
      deserialized = type.deserialize(iso_string)
      expect(deserialized).to be_a(Time)
    end
  end

  describe "Registry" do
    it "registers default types" do
      expect(ActiveCodeFirst::Types::Registry.registered?(:string)).to be true
      expect(ActiveCodeFirst::Types::Registry.registered?(:integer)).to be true
      expect(ActiveCodeFirst::Types::Registry.registered?(:boolean)).to be true
      expect(ActiveCodeFirst::Types::Registry.registered?(:time)).to be true
    end

    it "looks up registered types" do
      type_class = ActiveCodeFirst::Types::Registry.lookup(:string)
      expect(type_class).to eq(ActiveCodeFirst::Types::String)
    end

    it "raises error for unregistered types" do
      expect {
        ActiveCodeFirst::Types::Registry.lookup(:unknown)
      }.to raise_error(ActiveCodeFirst::TypeNotFoundError)
    end

    it "can register custom types" do
      custom_type = Class.new(ActiveCodeFirst::Types::Base)
      ActiveCodeFirst::Types::Registry.register(:custom, custom_type)
      expect(ActiveCodeFirst::Types::Registry.lookup(:custom)).to eq(custom_type)
    end
  end
end
