Feature: Model Definition
  As a developer
  I want to define models using a Code First approach
  So that I can easily create and manage data models

  Scenario: Define a simple model
    Given I have a model class
    When I define attributes on the model
    Then the model should have the defined attributes
    And I should be able to create instances with those attributes

  Scenario: Define a model with indices
    Given I have a model class
    When I define attributes with indices
    Then the model should track the indices
    And I should be able to query the index schema

  Scenario: Define a model with validations
    Given I have a model class with validations
    When I create an instance with invalid data
    Then the validation should fail
    And I should see validation errors

  Scenario: Define a model with custom adapter
    Given I have a model class
    When I specify a custom adapter
    Then the model should use that adapter
