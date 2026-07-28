@UnHappyPath
@ObtenerUsuarioNoExiste
Feature: Obtener usuario por ID inexistente

  Background:
    * url baseUrl

  Scenario: Obtener usuario con ID inválido

    * def idUsuario = '1234567890ABCDEF'

    Given path 'usuarios', idUsuario
    When method GET
    Then status 400

    And match response.message == 'Usuário não encontrado'