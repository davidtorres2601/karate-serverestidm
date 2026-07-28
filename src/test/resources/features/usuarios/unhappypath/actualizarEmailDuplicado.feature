@UnHappyPath
@ActualizarUsuarioDuplicado
Feature: Actualizar email existente

  Background:
    * url baseUrl

    * def usuario1 = call read('../happypath/crearUsuario.feature')
    * def usuario2 = call read('../happypath/crearUsuario.feature')

  Scenario: Intentar actualizar un usuario que no existe

    Given path 'usuarios', usuario2.idUsuario
    And request
    """
    {
      "nome": "David Actualizado",
      "email": "#(usuario1.email)",
      "password": "123456",
      "administrador": "true"
    }
    """
    When method PUT
    Then status 400

    And match response.message == 'Este email já está sendo usado'