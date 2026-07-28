@CrudUsuario
Feature: CRUD completo de Usuario

  Background:
    * url baseUrl

  Scenario: Ejecutar CRUD completo

    * call read('crearUsuario.feature')
    * call read('obtenerUsuario.feature')
    * call read('listarUsuarios.feature')
    * call read('actualizarUsuario.feature')
    * call read('eliminarUsuario.feature')