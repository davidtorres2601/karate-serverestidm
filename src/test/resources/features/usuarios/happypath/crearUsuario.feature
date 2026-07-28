@HappyPath
@CrearUsuario
Feature: Crear usuario

  Background:
    * url baseUrl

  Scenario: Registrar usuario correctamente

    * def usuarioSchema = read('classpath:schemas/usuarioSchema.json')

    * def random = java.util.UUID.randomUUID().toString()
    * def email = random + '@test.com'

    Given path 'usuarios'
    And request
    """
    {
      "nome": "David Automation",
      "email": "#(email)",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method POST
    Then status 201

    And match response.message == 'Cadastro realizado com sucesso'
    And match response._id == '#string'

    * def idUsuario = response._id

    # Validar el esquema del usuario creado
    Given path 'usuarios', idUsuario
    When method GET
    Then status 200
    And match response == usuarioSchema