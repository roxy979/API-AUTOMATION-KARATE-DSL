@go

Feature: Consultar una reserva en Restful Booker

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * def bookingId = 1

  @validarId
  Scenario: Consultar una reserva y validar su respuesta
    Given path '/booking', bookingId
    When method GET
    Then status 200
    And match response.firstname == '#string'

  @validarTipos
  Scenario: Consultar una reserva y validar los tipos de datos del body
    Given path '/booking', bookingId
    When method GET
    Then status 200

    And match response ==
    """
    {
      "firstname": "#string",
      "lastname": "#string",
      "totalprice": "#number",
      "depositpaid": "#boolean",
      "bookingdates": {
        "checkin": "#string",
        "checkout": "#string"
      },
      "additionalneeds": "##string"
    }
    """
