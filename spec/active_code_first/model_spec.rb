# frozen_string_literal: true

require "spec_helper"

RSpec.describe ActiveCodeFirst::Model do
  let(:test_model_class) do
    Class.new do
      include ActiveCodeFirst::Model

      attribute :name, :string
      attribute :age, :integer
      attribute :active, :boolean, default: true

      def self.name
        "TestModel"
      end
    end
  end

  describe "attribute definition" do
    it "defines attributes" do
      expect(test_model_class.attributes_schema.keys).to include(:name, :age, :active)
    end

    it "creates getter methods" do
      instance = test_model_class.new(name: "John")
      expect(instance.name).to eq("John")
    end

    it "creates setter methods" do
      instance = test_model_class.new
      instance.name = "Jane"
      expect(instance.name).to eq("Jane")
    end

    it "validates attribute types on setter" do
      instance = test_model_class.new
      expect {
        instance.age = "not a number"
      }.to raise_error(ActiveCodeFirst::ValidationError)
    end

    it "uses default values" do
      instance = test_model_class.new
      expect(instance.active).to eq(true)
    end
  end

  describe "initialization" do
    it "initializes with attributes" do
      instance = test_model_class.new(name: "John", age: 30)
      expect(instance.name).to eq("John")
      expect(instance.age).to eq(30)
    end

    it "accepts string keys" do
      instance = test_model_class.new("name" => "John")
      expect(instance.name).to eq("John")
    end
  end

  describe "#attributes" do
    it "returns all attributes as hash" do
      instance = test_model_class.new(name: "John", age: 30)
      attrs = instance.attributes
      expect(attrs[:name]).to eq("John")
      expect(attrs[:age]).to eq(30)
    end
  end

  describe "#to_h" do
    it "returns attributes hash" do
      instance = test_model_class.new(name: "John")
      expect(instance.to_h).to eq(instance.attributes)
    end
  end

  describe "adapter configuration" do
    it "uses default adapter when not specified" do
      expect(test_model_class.adapter).to eq(:active_record)
    end

    it "allows setting custom adapter" do
      test_model_class.adapter :sequel
      expect(test_model_class.adapter).to eq(:sequel)
    end
  end

  describe "table name" do
    it "generates default table name" do
      expect(test_model_class.table_name).to eq("testmodels")
    end

    it "allows setting custom table name" do
      test_model_class.table_name = "custom_table"
      expect(test_model_class.table_name).to eq("custom_table")
    end
  end

  describe "indices" do
    let(:indexed_model) do
      Class.new do
        include ActiveCodeFirst::Model

        attribute :email, :string, index: true
        attribute :name, :string
        index :name_email, [:name, :email]

        def self.name
          "IndexedModel"
        end
      end
    end

    it "tracks attribute indices" do
      expect(indexed_model.attribute_indices).to include(:email)
    end

    it "tracks explicit indices" do
      expect(indexed_model.indices_schema.keys).to include(:name_email)
    end

    it "returns all indices" do
      all = indexed_model.all_indices
      expect(all.map { |i| i[:name] }).to include(:name_email)
    end
  end

  describe "validations" do
    let(:validated_model) do
      Class.new do
        include ActiveCodeFirst::Model

        attribute :email, :string
        attribute :age, :integer

        validates :email, presence: true
        validates :age, numericality: { greater_than: 0 }

        def self.name
          "ValidatedModel"
        end
      end
    end

    it "validates presence" do
      instance = validated_model.new(age: 25)
      expect(instance.valid?).to be false
      expect(instance.errors).to include("email is required")
    end

    it "validates numericality" do
      instance = validated_model.new(email: "test@example.com", age: 0)
      expect(instance.valid?).to be false
      expect(instance.errors).to include("age must be greater than 0")
    end

    it "passes validation with valid data" do
      instance = validated_model.new(email: "test@example.com", age: 25)
      expect(instance.valid?).to be true
    end

    it "raises error on validate!" do
      instance = validated_model.new(age: 25)
      expect {
        instance.validate!
      }.to raise_error(ActiveCodeFirst::ValidationError)
    end
  end
end
