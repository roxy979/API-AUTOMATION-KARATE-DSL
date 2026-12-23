
Feature: Actualizar una reserva en Restful Booker

  Background:
    * url baseUrl
    * def bookingId = 1

    # Autenticacion
    * def authBody =
    """
    {
      "username": "admin",
      "password": "password123"
    }
    """

    Given path '/auth'
    And request authBody
    When method POST
    Then status 200
    * def token = response.token

    # Datos para actualizar la reserva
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

  @validarId
  Scenario: Actualizar una reserva y validar el nombre
    Given path '/booking', bookingId
    And header Cookie = 'token=' + token
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'
    And request requestBody
    When method PUT
    Then status 200
    And match response.firstname == 'Rosana'

  @validarBody
  Scenario: Actualizar una reserva y validar el body completo
    Given path '/booking', bookingId
    And header Cookie = 'token=' + token
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'
    And request requestBody
    When method PUT
    Then status 200

    And match response ==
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
