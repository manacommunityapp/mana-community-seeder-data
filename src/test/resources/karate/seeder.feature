Feature: Seeder Data microservice health and SUPER_ADMIN Basic-auth guard

  Background:
    * url baseUrl

  Scenario: Health endpoint is accessible and sample seed endpoint rejects unauthenticated or non-super-admin
    Given path '/actuator/health'
    When method GET
    Then status 200

    Given path '/api/admin/seed'
    When method POST
    Then match [401, 403] contains responseStatus

    Given path '/api/admin/seed'
    And header Authorization = 'Basic ' + residentBasic
    When method POST
    Then match [401, 403] contains responseStatus
