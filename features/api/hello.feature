Feature: Hello API

  Scenario: User calls hello endpoint
    When I send a GET request to "/api/v1/hello"
    Then the response status should be 200
    And the response body should contain "Merhaba"
