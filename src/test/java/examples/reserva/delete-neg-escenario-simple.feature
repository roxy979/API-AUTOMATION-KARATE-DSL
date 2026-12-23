Feature: Pruebas negativas DELETE de reservas en Restful Booker

  Background:
    * url baseUrl
    * def bookingId = 1

  @validarDeleteSinToken
  Scenario: Intentar eliminar una reserva sin autenticación
    Given path '/booking', bookingId
    When method DELETE
    Then status 403