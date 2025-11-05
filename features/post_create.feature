Feature: Post Creation

  Scenario: User successfully creates a post
    Given I have a valid post payload
    When I send a POST request to "/api/v1/posts"
    Then the response status should be 201
    And the response should contain the created post title
