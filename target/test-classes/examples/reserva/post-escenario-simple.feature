
Feature: Crear reservas de hotel en Restful Booker

  Background:
    * url baseUrl
    * path '/booking'
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'

  @validarId
  Scenario: Crear una reserva y validar solamente el ID

    * def requestBody = read('booking.json')
    * def testDataId = Math.floor(Math.random() * 100) + 1
    * set requestBody.firstname = 'Rosana ' + testDataId

    Given request requestBody
    When method POST
    Then status 200
    And match response.bookingid == '#number'

    * print 'Respuesta del escenario:', response


  @validarBody
  Scenario: Crear una reserva y validar todo el body

    * def requestBody = read('booking.json')
    * def testDataId = Math.floor(Math.random() * 100) + 1
    * set requestBody.firstname = 'Rosana ' + testDataId

    Given request requestBody
    When method POST
    Then status 200
    And match response.bookingid == '#number'
    And match response.booking == requestBody

    * print 'Respuesta del escenario:', response

