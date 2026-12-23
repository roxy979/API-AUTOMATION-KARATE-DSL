
Feature: Crear reservas de hotel utilizando Scenario Outline

  Background:
    * url baseUrl
    * path '/booking'
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'

  @validarId
  Scenario Outline: Crear una reserva y validar solamente el ID

    Given request
    """
    {
      "firstname": "<firstname>",
      "lastname": "<lastname>",
      "totalprice": <totalprice>,
      "depositpaid": <depositpaid>,
      "bookingdates": {
        "checkin": "<checkin>",
        "checkout": "<checkout>"
      },
      "additionalneeds": "<additionalneeds>"
    }
    """

    When method POST
    Then status 200
    And match response.bookingid == '#number'

    Examples:
      | firstname | lastname  | totalprice | depositpaid | checkin    | checkout   | additionalneeds |
      | Rosana    | Contreras | 150        | true        | 2026-12-22 | 2026-12-25 | Breakfast       |
      | Juan      | Perez     | 200        | false       | 2026-12-26 | 2026-12-29 | Lunch           |


  @validarBody
  Scenario Outline: Crear una reserva y validar todo el body

    Given request
    """
    {
      "firstname": "<firstname>",
      "lastname": "<lastname>",
      "totalprice": <totalprice>,
      "depositpaid": <depositpaid>,
      "bookingdates": {
        "checkin": "<checkin>",
        "checkout": "<checkout>"
      },
      "additionalneeds": "<additionalneeds>"
    }
    """

    When method POST
    Then status 200
    And match response.bookingid == '#number'
    And match response.booking ==
    """
    {
      "firstname": "<firstname>",
      "lastname": "<lastname>",
      "totalprice": <totalprice>,
      "depositpaid": <depositpaid>,
      "bookingdates": {
        "checkin": "<checkin>",
        "checkout": "<checkout>"
      },
      "additionalneeds": "<additionalneeds>"
    }
    """

    Examples:
      | firstname | lastname  | totalprice | depositpaid | checkin    | checkout   | additionalneeds |
      | Maria     | Gomez     | 300        | true        | 2026-12-22 | 2026-12-26 | Dinner          |
      | Pedro     | Lopez     | 250        | false       | 2026-12-27 | 2026-12-30 | WiFi            |
