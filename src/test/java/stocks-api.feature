Feature: Practice

  Scenario: Verify user list
    Given url 'https://jsonplaceholder.typicode.com/users/1'
    When method get
    Then status 200
    And match response.company.name == 'Romaguera-Crona'