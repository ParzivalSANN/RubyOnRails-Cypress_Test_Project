Feature: User Registration

  Scenario: User successfully signs up
    Given I have a valid user payload
    When I send a POST request to "/api/v1/users"
    Then the user creation response status should be 201
    And the response should contain the created user email
