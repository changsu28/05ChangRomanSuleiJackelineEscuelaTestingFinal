# Escuela Testing Final – Automatización API con Karate

Este proyecto corresponde a la **Tarea Final de Automatización de APIs**, donde se automatizan los módulos **User** y **Store** de la :contentReference[oaicite:0]{index=0} utilizando **Karate Framework**.

La automatización valida tanto **casos exitosos (Happy Path)** como **casos de error (Unhappy Path)**, cumpliendo con buenas prácticas de configuración y estructura.

---

## 🛠 Tecnologías Utilizadas

- Java 11
- Maven
- Karate Framework
- IntelliJ IDEA

---

## 📌 Alcance de la Automatización

### Módulo User
Se automatizan los siguientes escenarios:
- Crear un usuario correctamente (Happy Path)
- Consultar un usuario existente
- Consultar un usuario inexistente (Unhappy Path)
- Eliminar un usuario inexistente (Unhappy Path)

### Módulo Store
Se automatizan los siguientes escenarios:
- Crear una orden válida (Happy Path)
- Consultar una orden existente
- Consultar una orden inexistente (Unhappy Path)

---

## ⚙️ Configuración del Proyecto

La URL base del servicio se centraliza en el archivo: src/test/resources/karate-config.js

Esto permite:
- No exponer datos sensibles directamente en los escenarios
- Facilitar el mantenimiento del proyecto
- Cumplir con buenas prácticas de automatización

---

## 🏷️ Tags Utilizados

Los escenarios están organizados mediante tags para facilitar su ejecución:

- `@user` → Escenarios del módulo User
- `@store` → Escenarios del módulo Store
- `@happy` → Casos exitosos
- `@unhappy` → Casos de error

---

## ▶️ Ejecución de las Pruebas

Desde la raíz del proyecto, ejecutar el siguiente comando:

```bash
mvn clean test