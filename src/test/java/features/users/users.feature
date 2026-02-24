Feature: Petstore - User API Tests

  Background:
    * url baseUrl
    * def jsonCrearUsuario       = read('classpath:features/jsonData/crearUsuario.json')
    * def jsonCrearListaUsuarios = read('classpath:features/jsonData/crearListaUsuarios.json')
    * def jsonCrearUsuarioGet    = read('classpath:features/jsonData/crearUsuarioGet.json')
    * def jsonCrearUsuarioUpdate = read('classpath:features/jsonData/crearUsuarioUpdate.json')
    * def jsonActualizarUsuario  = read('classpath:features/jsonData/actualizarUsuario.json')
    * def jsonCrearUsuarioDelete = read('classpath:features/jsonData/crearUsuarioDelete.json')
    * def jsonCrearUsuarioLogin  = read('classpath:features/jsonData/crearUsuarioLogin.json')

  @regresion @TEST-1 @happypath
  Scenario: Crear un usuario exitosamente
    Given path '/user'
    And request jsonCrearUsuario
    When method post
    Then status 200
    And match response.message != null

  @regresion @TEST-2 @happypath
  Scenario: Crear multiples usuarios con una lista
    Given path '/user/createWithList'
    And request jsonCrearListaUsuarios
    When method post
    Then status 200

  @regresion @TEST-3 @happypath
  Scenario: Obtener un usuario por username
    Given path '/user'
    And request jsonCrearUsuarioGet
    When method post
    Then status 200

    Given path '/user/testuser_get'
    When method get
    Then status 200
    And match response.username  == 'testuser_get'
    And match response.firstName == 'Test'
    And match response.lastName  == 'User'
    And match response.email     == 'testget@test.com'

  @regresion @TEST-4 @happypath
  Scenario: Actualizar un usuario exitosamente
    Given path '/user'
    And request jsonCrearUsuarioUpdate
    When method post
    Then status 200

    Given path '/user/testuser_update'
    And request jsonActualizarUsuario
    When method put
    Then status 200

    Given path '/user/testuser_update'
    When method get
    Then status 200
    And match response.firstName == 'Despues'
    And match response.lastName  == 'Actualizado'
    And match response.email     == 'despues@test.com'

  @regresion @TEST-5 @happypath
  Scenario: Eliminar un usuario exitosamente
    Given path '/user'
    And request jsonCrearUsuarioDelete
    When method post
    Then status 200

    Given path '/user/testuser_delete'
    When method delete
    Then status 200

  @regresion @TEST-6 @happypath
  Scenario: Login de usuario exitoso
    Given path '/user'
    And request jsonCrearUsuarioLogin
    When method post
    Then status 200

    Given path '/user/login'
    And param username = 'loginuser'
    And param password = 'loginpass'
    When method get
    Then status 200
    And match response.message contains 'logged in user session'

  @regresion @TEST-7 @happypath
  Scenario: Logout de usuario exitoso
    Given path '/user/logout'
    When method get
    Then status 200


  @regresion @TEST-8 @unhappypath @invalid-data
  Scenario: Crear un usuario con body vacío
    Given path '/user'
    And request {}
    When method post
    Then status 200
    And match response.code    == 200
    And match response.message == '0'

  @regresion @TEST-9 @unhappypath @invalid-data
  Scenario: Login con credenciales incorrectas
    Given path '/user/login'
    And param username = 'usuario_inexistente'
    And param password = 'wrongpassword'
    When method get
    Then status 200
    And match response.message contains 'logged in user session'

  @regresion @TEST-10 @unhappypath @invalid-data
  Scenario: Actualizar un usuario con body vacío
    Given path '/user/arturodev'
    And request {}
    When method put
    Then status 200
    And match response.message == '0'


  @regresion @TEST-11 @unhappypath @duplicate
  Scenario: Eliminar un usuario ya eliminado
    # Paso 1: crear el usuario
    Given path '/user'
    And request
      """
      {
        "id": 140,
        "username": "usuario_doble_delete",
        "firstName": "Double",
        "lastName": "Delete",
        "email": "doubledelete@test.com",
        "password": "pass333",
        "phone": "600000001",
        "userStatus": 1
      }
      """
    When method post
    Then status 200

    # Paso 2: primera eliminación — debe funcionar
    Given path '/user/usuario_doble_delete'
    When method delete
    Then status 200

    # Paso 3: segunda eliminación — debe fallar con 404
    Given path '/user/usuario_doble_delete'
    When method delete
    Then status 404

  @regresion @TEST-12 @unhappypath @boundary
  Scenario: Obtener un usuario inexistente
    Given path '/user/usuario_inexistente_xyz'
    When method get
    Then status 404
