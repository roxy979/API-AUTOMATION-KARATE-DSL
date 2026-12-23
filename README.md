# 🚀 API Automation Testing – Restful Booker

## 📌 Descripción del proyecto

Proyecto de automatización de pruebas de API REST desarrollado con **Java y Karate DSL**, utilizando Maven para la gestión y ejecución de pruebas automatizadas.

El objetivo es validar el comportamiento de los principales endpoints de **Restful Booker**, verificando códigos de estado HTTP, estructuras JSON, tipos de datos y respuestas del servicio.

## 🛠️ Tecnologías y herramientas

Para instalar y ejecutar este proyecto se necesitan las siguientes herramientas:

| Tecnología | Versión | Documentación / Descarga |
|---|---|---|
| Java JDK | 17 | [Oracle Java](https://www.oracle.com/java/technologies/downloads/) |
| Apache Maven | 3.x | [Maven](https://maven.apache.org/download.cgi) |
| Karate DSL | 1.5.1 | [Karate Documentation](https://github.com/karatelabs/karate) |
| JUnit 5 | Integrado mediante Karate | [JUnit 5](https://junit.org/junit5/) |
| IntelliJ IDEA | Community Edition | [JetBrains](https://www.jetbrains.com/idea/download/) |
| Git | Opcional | [Git](https://git-scm.com/downloads) |

## 🌐 API bajo prueba

**Restful Booker**

- Sitio web: https://restful-booker.herokuapp.com/
- Base URL: `https://restful-booker.herokuapp.com`
- Documentación de la API: https://restful-booker.herokuapp.com/apidoc/index.html
- Repositorio oficial: https://github.com/mwinteringham/restful-booker

Restful Booker es una API REST de práctica que permite realizar operaciones CRUD sobre reservas de hotel.

### Endpoints automatizados

Se automatizaron las siguientes operaciones:

| Método HTTP | Endpoint | Descripción |
|---|---|---|
| GET | `/booking` | Consultar listado de reservas. |
| GET | `/booking/{id}` | Consultar una reserva por ID. |
| POST | `/booking` | Crear una nueva reserva. |
| PUT | `/booking/{id}` | Actualizar una reserva existente. |
| DELETE | `/booking/{id}` | Eliminar una reserva. |

También se utiliza el endpoint `POST /auth` para obtener el token de autenticación requerido en las operaciones protegidas.

### 🔍 Validaciones implementadas

- Validación de códigos de estado HTTP.
- Validación de identificadores de reservas.
- Validación de estructuras y contenido JSON.
- Validación de tipos de datos.
- Pruebas positivas y negativas.
- Generación de datos de prueba dinámicos.
- Autenticación mediante token para operaciones protegidas.

## 📁 Estructura del proyecto

```text
apiauto/
│
├── src/
│   └── test/
│       └── java/
│           ├── examples/
│           │   └── reserva/
│           │       ├── booking.json
│           │       ├── post-escenario-simple.feature
│           │       ├── post-escenario-outline.feature
│           │       ├── get-escenario-simple.feature
│           │       ├── put-escenario-simple.feature
│           │       └── delete-escenario-simple.feature
│           │
│           ├── ReservaRunner.java
│           └── karate-config.js
│
├── target/
│   └── karate-reports/
│
├── pom.xml
└── README.md
```

## ⚙️ Instalación y configuración

### 1. Clonar el repositorio

```bash
git clone URL_DEL_REPOSITORIO
```

### 2. Abrir el proyecto

Abrir la carpeta del proyecto desde IntelliJ IDEA.

### 3. Verificar las herramientas

Desde una terminal ejecutar:

```bash
java -version
mvn -version
```

Verificar que Java 17 y Maven estén correctamente instalados y configurados.

### 4. Descargar las dependencias

Desde la raíz del proyecto ejecutar:

```bash
mvn clean install
```

Maven descargará las dependencias definidas en el archivo `pom.xml`.

## ▶️ Ejecución de las pruebas

Las pruebas pueden ejecutarse de dos maneras:

### Opción 1: Desde IntelliJ IDEA

1. Abrir el proyecto en IntelliJ IDEA.
2. Ubicar la clase `ReservaRunner.java`.
3. Ejecutar el runner mediante la opción **Run**.

También se puede configurar Maven desde:

**Run → Edit Configurations → Maven**

En el campo de comandos ingresar:

```bash
clean test "-Dkarate.options=--tags @go" -Dtest=ReservaRunner
```

La etiqueta `@go` permite seleccionar los escenarios que se desean ejecutar.

### Opción 2: Desde la terminal

Ubicarse en la carpeta raíz del proyecto y ejecutar:

**Ejecutar todos los escenarios del runner:**

```bash
mvn clean test -Dtest=ReservaRunner
```

**Ejecutar escenarios por tag:**

```bash
mvn clean test "-Dkarate.options=--tags @go" -Dtest=ReservaRunner
```

**Ejecutar un escenario o grupo específico:**

```bash
mvn clean test "-Dkarate.options=--tags @validarId" -Dtest=ReservaRunner
```

Para ejecutar varios tags:

```bash
mvn clean test "-Dkarate.options=--tags @validarId or @validarBody" -Dtest=ReservaRunner
```

Los tags utilizados deben existir en los archivos `.feature`.

## 📊 Reportes de ejecución

Karate genera reportes HTML automáticamente al ejecutar las pruebas.

Los resultados se almacenan en:

```text
target/karate-reports/
```

Se generan reportes individuales asociados a las features ejecutadas, donde se pueden consultar:

- Escenarios ejecutados.
- Pasos realizados.
- Resultados exitosos y fallidos.
- Detalles de errores.
- Información de las respuestas recibidas.

Los reportes HTML pueden abrirse desde un navegador para facilitar el análisis de resultados.

## 🤖 Uso de ChatGPT como herramienta de apoyo

Durante el desarrollo se utilizó **ChatGPT** como herramienta de asistencia para el aprendizaje y la implementación de automatización con Karate DSL.

Se utilizó como apoyo para:

- Interpretar requerimientos de API.
- Diseñar escenarios positivos y negativos.
- Adaptar ejercicios a los endpoints de Restful Booker.
- Construir validaciones con Karate.
- Resolver errores de ejecución.
- Comprender y mejorar la estructura del código.

### Ejemplo de prompt utilizado

```text
Actuá como un experto en automatización de APIs
con Karate DSL y Java.

Tengo el siguiente requerimiento:

La API es Restful Booker.
La Base URL es:
https://restful-booker.herokuapp.com

El método es GET y el path es:
/booking/{id}

Necesito una feature que contenga:
- Background con la configuración necesaria.
- Un escenario positivo que valide el status 200.
- Un escenario negativo que valide el status 404
  cuando la reserva no existe.

Utilizá Karate DSL versión 1.5.1.
Mantené una estructura clara y explicá cada
validación implementada.
```

ChatGPT fue utilizado como complemento del proceso de aprendizaje. El diseño, la ejecución y la verificación de las pruebas se realizaron sobre el proyecto.

## 💡 Buenas prácticas aplicadas

- Separación de configuración general mediante `karate-config.js`.
- Reutilización de datos de prueba mediante archivos JSON.
- Uso de `Background` para configuraciones comunes.
- Organización de escenarios mediante archivos `.feature`.
- Uso de etiquetas (`tags`) para ejecutar pruebas específicas.
- Generación de datos dinámicos para evitar duplicación.
- Validación explícita de status codes y respuestas.
- Uso de autenticación cuando el endpoint lo requiere.
- Mantenimiento de una estructura clara y reutilizable.
- Uso de Git para el control de versiones.

**Consideración:** Restful Booker es una API pública de práctica. Sus datos se restablecen periódicamente, por lo que los identificadores y las reservas creadas pueden cambiar o desaparecer entre ejecuciones. No debe utilizarse para pruebas de producción.

## 👩‍💻 Autor

**Rosana Contreras**

Proyecto desarrollado con fines de aprendizaje y práctica profesional en automatización de pruebas de APIs REST utilizando Java y Karate DSL.