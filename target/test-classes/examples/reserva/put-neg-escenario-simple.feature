Feature: Pruebas negativas PUT de reservas en Restful Booker

  Background:
    * url baseUrl
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'
    * def bookingId = 1

    * def requestBody =
    """
    {
      "firstname": "Rosana",
      "lastname": "Contreras",
      "totalprice": 500,
      "depositpaid": true,
      "bookingdates": {
        "checkin": "2026-12-21",
        "checkout": "2026-12-25"
      },
      "additionalneeds": "Breakfast"
    }
    """

  @validarPutSinToken
  Scenario: Intentar actualizar una reserva sin autenticación
    Given path '/booking', bookingId
    And request requestBody
    When method PUT
    Then status 403