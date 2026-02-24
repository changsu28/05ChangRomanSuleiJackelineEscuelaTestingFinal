Feature: Petstore - Store API Tests

  Background:
    * url baseUrl
    * def jsonCrearOrden       = read('classpath:features/jsonData/crearOrden.json')
    * def jsonCrearOrdenGet    = read('classpath:features/jsonData/crearOrdenGet.json')
    * def jsonCrearOrdenDelete = read('classpath:features/jsonData/crearOrdenDelete.json')


  @regresion @TEST-1 @happypath
  Scenario: Crear una orden exitosamente
    Given path '/store/order'
    And request jsonCrearOrden
    When method post
    Then status 200
    And match response.id       == 10
    And match response.petId    == 1
    And match response.quantity == 2
    And match response.status   == 'placed'
    And match response.complete == true

  @regresion @TEST-2 @happypath
  Scenario: Obtener una orden por ID exitosamente
    # Paso 1: crear la orden
    Given path '/store/order'
    And request jsonCrearOrdenGet
    When method post
    Then status 200

    # Paso 2: consultar la orden creada
    Given path '/store/order/5'
    When method get
    Then status 200
    And match response.id     == 5
    And match response.petId  == 1
    And match response.status == 'placed'

  @regresion @TEST-3 @happypath
  Scenario: Eliminar una orden exitosamente
    # Paso 1: crear la orden
    Given path '/store/order'
    And request jsonCrearOrdenDelete
    When method post
    Then status 200

    # Paso 2: eliminar la orden creada
    Given path '/store/order/8'
    When method delete
    Then status 200

  @regresion @TEST-4 @happypath
  Scenario: Obtener el inventario de la tienda
    Given path '/store/inventory'
    When method get
    Then status 200
    And match response != null
    And match response == '#object'

  @regresion @TEST-5 @happypath
  Scenario Outline: Crear una orden con diferentes estados válidos
    Given path '/store/order'
    And request
      """
      {
        "id": <id>,
        "petId": 3,
        "quantity": 1,
        "shipDate": "2026-03-01T00:00:00.000+0000",
        "status": "<estado>",
        "complete": false
      }
      """
    When method post
    Then status 200
    And match response.status == '<estado>'

    Examples:
      | id | estado    |
      | 20 | placed    |
      | 21 | approved  |
      | 22 | delivered |

  @regresion @TEST-6 @unhappypath @invalid-data
  Scenario: Crear una orden con body vacío
    # La API acepta body vacío y crea una orden con valores por defecto
    Given path '/store/order'
    And request {}
    When method post
    Then status 200
    And match response.id       == '#number'
    And match response.complete == false

  @regresion @TEST-7 @unhappypath @invalid-data
  Scenario: Crear una orden con quantity negativa
    # La API acepta quantity negativa sin validar — documentamos este comportamiento
    Given path '/store/order'
    And request
      """
      {
        "id": 30,
        "petId": 1,
        "quantity": -1,
        "shipDate": "2026-02-23T00:00:00.000+0000",
        "status": "placed",
        "complete": false
      }
      """
    When method post
    Then status 200
    And match response.id       == 30
    And match response.quantity == -1

  @regresion @TEST-8 @unhappypath @invalid-data
  Scenario: Crear una orden con petId como string
    # La API responde 500 cuando recibe un tipo de dato incorrecto
    Given path '/store/order'
    And request
      """
      {
        "id": 33,
        "petId": "no-es-un-numero",
        "quantity": 1,
        "shipDate": "2026-02-23T00:00:00.000+0000",
        "status": "placed",
        "complete": false
      }
      """
    When method post
    Then status 500
    And match response.message == 'something bad happened'

  @regresion @TEST-9 @unhappypath @invalid-data
  Scenario: Crear una orden con fecha en formato inválido
    # La API responde 500 ante un formato de fecha incorrecto
    Given path '/store/order'
    And request
      """
      {
        "id": 34,
        "petId": 1,
        "quantity": 1,
        "shipDate": "fecha-invalida",
        "status": "placed",
        "complete": false
      }
      """
    When method post
    Then status 500
    And match response.message == 'something bad happened'


  @regresion @TEST-10 @unhappypath @duplicate
  Scenario: Eliminar una orden ya eliminada
    Given path '/store/order'
    And request
      """
      {
        "id": 60,
        "petId": 1,
        "quantity": 1,
        "shipDate": "2026-02-23T00:00:00.000+0000",
        "status": "placed",
        "complete": false
      }
      """
    When method post
    Then status 200

    Given path '/store/order/60'
    When method delete
    Then status 200

    Given path '/store/order/60'
    When method delete
    Then status 404


  @regresion @TEST-11 @unhappypath @boundary
  Scenario: Eliminar una orden con ID inexistente
    Given path '/store/order/88888'
    When method delete
    Then status 404

  @regresion @TEST-12 @unhappypath @boundary
  Scenario: Crear una orden con quantity igual a cero
    # La API acepta quantity 0 sin validar — documentamos este comportamiento
    Given path '/store/order'
    And request
      """
      {
        "id": 70,
        "petId": 1,
        "quantity": 0,
        "shipDate": "2026-02-23T00:00:00.000+0000",
        "status": "placed",
        "complete": false
      }
      """
    When method post
    Then status 200
    And match response.quantity == 0
