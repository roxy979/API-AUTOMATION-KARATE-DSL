
Feature: Pruebas negativas POST de reservas en Restful Booker

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'

  @validarPostDatosIncompletos
  Scenario: Intentar crear una reserva sin el apellido
    * def requestBody =
    """
    {
      "firstname": "Rosana",
      "totalprice": 500,
      "depositpaid": true,
      "bookingdates": {
        "checkin": "2026-12-21",
        "checkout": "2026-12-25"
      },
      "additionalneeds": "Breakfast"
    }
    """

    Given path '/booking'
    And request requestBody
    When method POST
    Then status 500