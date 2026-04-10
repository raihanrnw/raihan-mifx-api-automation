Feature: Test ReqRes Users Endpoint

  Background:
    # defined the steps file that we want to call in script
    * def getUserEndpoint = read('../steps/get-users-endpoint.feature')

  Scenario: TC-01 to TC-05 - Get users on page 2 and validate schema/data

    # calling the url with re-useable script to get-users-endpoint and passing data pageNumber and apiKey
    * def apiCall = call getUserEndpoint { pageNumber: 2, apiKey: 'reqres_b2acd70468a54b77a975410b9acd7de5' }

    # defined the response and status from response api url
    * def response = apiCall.response
    * def status = apiCall.responseStatus

    # assertion response api
    # verify the api status is 200
    * match status == 200
    # verify the id page is 2
    * match response.page == 2
    # verify every data is not null and the data types is correct
    * match each response.data ==
    """
    {
      "id": '#number',
      "email": '#string',
      "first_name": '#string',
      "last_name": '#string',
      "avatar": '#string'
    }
    """

    # verify the value total is matched between total and (data in per_page * data in total_page) should be same value
    * def expectedTotal = response.per_page * response.total_pages
    * match response.total == expectedTotal

    # verify the performance response time of calling the api
    * assert apiCall.responseTime < 2000


  Scenario: TC-06 - Edge Case: Request a page that does not exist
    # calling the url with re-useable script to get-users-endpoint and passing data pageNumber and apiKey
    # at this case i'm adjust the pageNumber id to 2000, my expectation it will be return empty array since there's no value data
    * def apiCall = call getUserEndpoint { pageNumber: 2000, apiKey: 'reqres_b2acd70468a54b77a975410b9acd7de5' }
    * def response = apiCall.response
    # verify data array is empty
    And match response.data == []