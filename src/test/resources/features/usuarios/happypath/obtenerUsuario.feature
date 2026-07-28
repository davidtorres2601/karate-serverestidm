@HappyPath
@ObtenerUsuario
Feature: Obtener usuario por ID

  Background:
    * url baseUrl

    * def crear = call read('crearUsuario.feature')
    * def idUsuario = crear.idUsuario

  Scenario: Obtener usuario existente

    * def usuarioSchema = read('classpath:schemas/usuarioSchema.json')

    Given path 'usuarios', idUsuario
    When method GET
    Then status 200

    * print response

    And match response == usuarioSchema
    And match response._id == idUsuario