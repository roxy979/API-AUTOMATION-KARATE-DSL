
Feature: Pruebas negativas GET de reservas en Restful Booker

  Background:
    * url baseUrl
    * header Accept = 'application/json'

  @getvalidar404
  Scenario: Consultar una reserva que no existe
    * def bookingId = 99999
    Given path '/booking', bookingId
    When method GET
    Then status 404
