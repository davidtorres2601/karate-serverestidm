@UnHappyPath
@EliminarUsuarioNoExiste
Feature: Eliminar usuario inexistente

  Background:
    * url baseUrl

  Scenario: Intentar eliminar un usuario que no existe

    * def idUsuario = '123456789abcdef'

    Given path 'usuarios', idUsuario
    When method DELETE
    Then status 200

    And match response.message == 'Nenhum registro excluído'