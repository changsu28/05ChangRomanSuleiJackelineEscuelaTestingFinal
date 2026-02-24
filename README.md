# API — Automatización con Karate DSL


Lo que hice fue automatizar pruebas de API REST utilizando **Karate DSL** sobre la API pública de [Swagger Petstore](https://petstore.swagger.io/), trabajando sobre dos módulos: **User** y **Store**.

Agregué archivos JSON separados para centralizar los datos de prueba y no tener que escribir los cuerpos de las peticiones directamente en los `.feature`. Esto hace el código más limpio y fácil de mantener.

Hice **12 escenarios en el módulo User** y **12 escenarios en el módulo Store**, de los cuales:

- **Módulo User:** 7 son happy path y 5 son unhappy path
- **Módulo Store:** 5 son happy path y 7 son unhappy path

Los escenarios de happy path validan que los endpoints funcionen correctamente con datos válidos — crear, consultar, actualizar, eliminar, login y logout. Los de unhappy path validan el comportamiento de la API ante datos inválidos, registros inexistentes, duplicados y valores extremos.

Agregué tags como `@happypath`, `@unhappypath` y `@regresion` para poder ejecutar los tests de forma selectiva sin tener que correr todo cada vez.

También agregué un `sleep` de 1500ms en los escenarios donde primero se crea un usuario u orden y luego se consulta, porque la API pública de Petstore a veces tarda en registrar los datos y el test fallaba con 404.

---

## Estructura del proyecto

```
changromansulei-escuelatestingfinal/
├── src/
│   └── test/
│       └── java/
│           ├── features/
│           │   ├── jsonData/
│           │   │   ├── actualizarUsuario.json
│           │   │   ├── crearListaUsuarios.json
│           │   │   ├── crearOrden.json
│           │   │   ├── crearOrdenDelete.json
│           │   │   ├── crearOrdenGet.json
│           │   │   ├── crearUsuario.json
│           │   │   ├── crearUsuarioDelete.json
│           │   │   ├── crearUsuarioGet.json
│           │   │   ├── crearUsuarioLogin.json
│           │   │   └── crearUsuarioUpdate.json
│           │   ├── store/
│           │   │   ├── store.feature
│           │   │   └── UserRunner.java
│           │   └── users/
│           │       └── users.feature
│           ├── karate-config.js
│           └── logback-test.xml
├── target/
├── .gitignore
├── pom.xml
└── README.md
```

---

## Requisitos

Para poder ejecutar el proyecto necesité tener instalado:

- Java 11 o superior
- Maven 3.6 o superior
- Conexión a internet (la API es pública: `https://petstore.swagger.io/v2`)

---

## Cómo ejecutar

### Todos los tests
```bash
mvn test
```
