# frozen_string_literal: true

Given("I have a model class") do
  @model_class = Class.new do
    include ActiveCodeFirst::Model

    def self.name
      "TestModel"
    end
  end
end

When("I define attributes on the model") do
  @model_class.class_eval do
    attribute :name, :string
    attribute :age, :integer
    attribute :active, :boolean, default: true
  end
end

Then("the model should have the defined attributes") do
  expect(@model_class.attributes_schema.keys).to include(:name, :age, :active)
end

Then("I should be able to create instances with those attributes") do
  instance = @model_class.new(name: "John", age: 30)
  expect(instance.name).to eq("John")
  expect(instance.age).to eq(30)
  expect(instance.active).to eq(true)
end

When("I define attributes with indices") do
  @model_class.class_eval do
    attribute :email, :string, index: true
    attribute :username, :string
    index :username_email, [:username, :email]
  end
end

Then("the model should track the indices") do
  expect(@model_class.attribute_indices).to include(:email)
  expect(@model_class.indices_schema.keys).to include(:username_email)
end

Then("I should be able to query the index schema") do
  indices = @model_class.all_indices
  expect(indices).not_to be_empty
end

Given("I have a model class with validations") do
  @model_class = Class.new do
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

When("I create an instance with invalid data") do
  @instance = @model_class.new(age: -5)
end

Then("the validation should fail") do
  expect(@instance.valid?).to be false
end

Then("I should see validation errors") do
  expect(@instance.errors).not_to be_empty
end

When("I specify a custom adapter") do
  @model_class.adapter :sequel
end

Then("the model should use that adapter") do
  expect(@model_class.adapter).to eq(:sequel)
end
