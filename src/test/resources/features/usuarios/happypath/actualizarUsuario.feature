@HappyPath
@ActualizarUsuario
Feature: Actualizar usuario

  Background:
    * url baseUrl

  Scenario: Actualizar usuario existente

    * def usuarioSchema = read('classpath:schemas/usuarioSchema.json')

    * def crear = call read('crearUsuario.feature')
    * def idUsuario = crear.idUsuario

    * def random = java.util.UUID.randomUUID().toString()
    * def email = random + '@test.com'

    Given path 'usuarios', idUsuario
    And request
    """
    {
      "nome": "David Actualizado",
      "email": "#(email)",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method PUT
    Then status 200

    And match response.message == 'Registro alterado com sucesso'

    # Validar que la actualización se realizó correctamente
    Given path 'usuarios', idUsuario
    When method GET
    Then status 200

    And match response == usuarioSchema
    And match response.nome == 'David Actualizado'
    And match response.email == email
    And match response.password == '123456'
    And match response.administrador == 'true'