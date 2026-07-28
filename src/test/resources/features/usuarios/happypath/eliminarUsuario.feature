@HappyPath
@EliminarUsuario
Feature: Eliminar usuario

  Background:
    * url baseUrl

    * def crear = call read('crearUsuario.feature')
    * def idUsuario = crear.idUsuario

  Scenario: Eliminar usuario existente

    Given path 'usuarios', idUsuario
    When method DELETE
    Then status 200

    And match response.message == 'Registro excluído com sucesso'

    # Verificar que el usuario fue eliminado
    Given path 'usuarios', idUsuario
    When method GET
    Then status 400
    And match response.message == 'Usuário não encontrado'