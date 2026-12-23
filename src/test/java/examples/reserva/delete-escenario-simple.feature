
Feature: Eliminar una reserva en Restful Booker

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

  @eliminarReserva
  Scenario: Eliminar una reserva y validar el status code
    Given path '/booking', bookingId
    And header Cookie = 'token=' + token
    When method DELETE
    Then status 201
