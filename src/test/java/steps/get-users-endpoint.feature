@ignore
Feature: Reusable endpoint call for getting users

  Background:
    * url 'https://reqres.in/api'
    # defined value apiKey to parsing value in user.feature (i'm using the personal API key that generate from app.reqres.in/api-keys)
    * header x-api-key = apiKey

  Scenario: Execute GET request
    Given path '/users'
    # defined the pageNumber value to parsing value in user.feature (example in question is call id 2)
    And param page = pageNumber
    When method get

    Then status 200
    # logging the response for easily debugging once get error
    * karate.log('response:', response)