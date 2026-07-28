# API Automation - ServeRest

Proyecto de automatización de pruebas para la API ServeRest utilizando Karate DSL.

## Tecnologías

- Java 17
- Maven
- Karate DSL 1.4.1
- JUnit 5
- IntelliJ IDEA

## Estructura del proyecto

```
src
└── test
    ├── java
    │   ├── features
    │   │   └── usuarios
    │   │       ├── happypath
    │   │       └── unhappypath
    │   ├── runners
    │   └── schemas
    └── resources
```

## Casos implementados

### Happy Path

- Crear usuario
- Obtener usuario por ID
- Listar usuarios
- Actualizar usuario
- Eliminar usuario

### UnHappy Path

- Crear usuario sin password
- Obtener usuario inexistente
- Eliminar usuario inexistente
- Actualizar con email duplicado

## Validaciones realizadas

- Código HTTP
- Mensajes de respuesta
- Validación de esquema JSON
- Datos dinámicos mediante UUID
- Validación posterior mediante consultas GET

## Ejecución

Ejecutar todos los escenarios:

```bash
mvn test
```

Ejecutar desde el Runner:

```java
return Karate.run("classpath:features/usuarios");
```

## Herramientas utilizadas

- Karate DSL
- Maven
- Java 17
- JUnit 5

## Autor

David Torres