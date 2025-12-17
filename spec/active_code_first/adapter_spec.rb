# frozen_string_literal: true

require "spec_helper"

RSpec.describe ActiveCodeFirst::Adapter do
  describe "Base" do
    let(:adapter) { ActiveCodeFirst::Adapter::Base.new(option1: "value1") }

    it "stores options" do
      expect(adapter.options).to eq({ option1: "value1" })
    end

    it "raises NotImplementedError for abstract methods" do
      model_class = double("ModelClass")

      expect { adapter.create_table(model_class) }.to raise_error(ActiveCodeFirst::NotImplementedError)
      expect { adapter.drop_table(model_class) }.to raise_error(ActiveCodeFirst::NotImplementedError)
      expect { adapter.table_exists?(model_class) }.to raise_error(ActiveCodeFirst::NotImplementedError)
      expect { adapter.add_column(model_class, :name, :string) }.to raise_error(ActiveCodeFirst::NotImplementedError)
      expect { adapter.remove_column(model_class, :name) }.to raise_error(ActiveCodeFirst::NotImplementedError)
      expect { adapter.change_column(model_class, :name, :text) }.to raise_error(ActiveCodeFirst::NotImplementedError)
      expect { adapter.add_index(model_class, :name) }.to raise_error(ActiveCodeFirst::NotImplementedError)
      expect { adapter.remove_index(model_class, :name) }.to raise_error(ActiveCodeFirst::NotImplementedError)
      expect { adapter.map_type(:string) }.to raise_error(ActiveCodeFirst::NotImplementedError)
    end

    describe "#as_json" do
      it "includes class name and options" do
        json = adapter.as_json
        expect(json["class_name"]).to eq("ActiveCodeFirst::Adapter::Base")
        expect(json[:option1]).to eq("value1")
      end
    end

    describe ".from_json" do
      it "creates instance from JSON data" do
        data = { "class_name" => "ActiveCodeFirst::Adapter::Base", option1: "value1" }
        instance = ActiveCodeFirst::Adapter::Base.from_json(data)
        expect(instance.options).to eq({ option1: "value1" })
      end
    end
  end

  describe "Registry" do
    let(:test_adapter_class) do
      Class.new(ActiveCodeFirst::Adapter::Base) do
        def self.name
          "TestAdapter"
        end
      end
    end

    before do
      ActiveCodeFirst::Adapter::Registry.reset!
    end

    it "registers adapters" do
      ActiveCodeFirst::Adapter::Registry.register(:test, test_adapter_class)
      expect(ActiveCodeFirst::Adapter::Registry.registered?(:test)).to be true
    end

    it "looks up registered adapters" do
      ActiveCodeFirst::Adapter::Registry.register(:test, test_adapter_class)
      adapter_class = ActiveCodeFirst::Adapter::Registry.lookup(:test)
      expect(adapter_class).to eq(test_adapter_class)
    end

    it "raises error for unregistered adapters" do
      expect {
        ActiveCodeFirst::Adapter::Registry.lookup(:unknown)
      }.to raise_error(ActiveCodeFirst::AdapterNotFoundError)
    end

    it "creates adapter instances" do
      ActiveCodeFirst::Adapter::Registry.register(:test, test_adapter_class)
      adapter = ActiveCodeFirst::Adapter::Registry.create(:test, option1: "value1")
      expect(adapter).to be_a(test_adapter_class)
      expect(adapter.options).to eq({ option1: "value1" })
    end
  end
end
