@HappyPath
@ListarUsuarios
Feature: Listar usuarios

  Background:
    * url baseUrl

  Scenario: Obtener listado de usuarios

    * def usuarioSchema = read('classpath:schemas/usuarioSchema.json')

    Given path 'usuarios'
    When method GET
    Then status 200

    And match response.quantidade == '#number'
    And match response.usuarios == '#[]'
    And match each response.usuarios == usuarioSchema