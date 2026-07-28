@UnHappyPath
@CrearUsuarioSinPassword
Feature: Crear usuario sin password

  Background:
    * url baseUrl

  Scenario: Intentar registrar un usuario sin password

    * def random = java.util.UUID.randomUUID().toString()
    * def email = random + '@test.com'

    Given path 'usuarios'
    And request
    """
    {
      "nome": "David Automation",
      "email": "#(email)",
      "administrador": "true"
    }
    """
    When method POST

    * print 'RESPONSE:', response

    Then status 400
    And match response.password == 'password é obrigatório'