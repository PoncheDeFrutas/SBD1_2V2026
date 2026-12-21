# SQL Server 2022

Configuración y ejecución local de Microsoft SQL Server 2022 Developer mediante Docker Compose, con conexión desde DataGrip.

## 1. Requisitos previos

- Git.
- Docker Engine o Docker Desktop.
- Docker Compose.
- DataGrip (controlador Microsoft SQL Server).

## 2. Configuración inicial

Desde la raíz del repositorio:

```bash
cd infra/sqlserver
```

Crear una copia de `.env.example` como `.env`.

**Linux y macOS:**

```bash
cp .env.example .env
```

**Windows (PowerShell):**

```powershell
Copy-Item .env.example .env
```

Editar `.env` y definir una contraseña robusta propia para `sa` (al menos ocho caracteres, con varias categorías de caracteres):

```dotenv
MSSQL_SA_PASSWORD=ReemplazarPorClaveRobusta2026!
```

No subir `.env` a Git ni distribuir contraseñas del laboratorio.

## 3. Iniciar SQL Server

```bash
docker compose up -d
```

Consultar el estado y los registros:

```bash
docker compose ps

docker compose logs -f sqlserver
```

Cuando aparezca el mensaje de que SQL Server está listo para conexiones, salir de los registros con `Ctrl + C`. El primer inicio puede tardar mientras se inicializa el motor. `docker compose ps` informa que el contenedor está ejecutándose, no necesariamente que SQL Server ya acepta conexiones.

## 4. Conexión desde DataGrip

Crear una fuente de datos **Microsoft SQL Server** con los siguientes datos:

| Parámetro | Valor |
|---|---|
| Nombre | SQL Server - Administrador |
| Host | `localhost` |
| Puerto | `1433` |
| Usuario | `sa` |
| Contraseña | Definida en `.env` |
| Base de datos inicial | `master` |
| Autenticación | Usuario y contraseña / SQL Server Authentication |

Instalar el controlador desde DataGrip cuando lo solicite. En una instancia de laboratorio local con certificado autofirmado, ajustar SSL para confiar en el certificado del servidor (`trustServerCertificate=true`) si se produce un error de validación TLS; no aplicar esa excepción a servidores de producción.

Ejemplo de URL JDBC local:

```text
jdbc:sqlserver://localhost:1433;databaseName=master;encrypt=true;trustServerCertificate=true
```

## 5. Crear la base de datos del laboratorio

Conectarse como `sa` a `master`, abrir `scripts/01_create_database.sql` y ejecutarlo en DataGrip.

Crear otra fuente de datos hacia `LAB_DB1` con el mismo servidor y credenciales para los ejemplos del laboratorio. Evitar desarrollar las tablas del proyecto en `master`.

> `sa` se utiliza únicamente para simplificar el arranque del laboratorio. Para una aplicación REST posterior, crear un usuario con permisos limitados y **no** emplear `sa` en la API.

## 6. Verificar el funcionamiento

Desde la fuente de datos `LAB_DB1`, ejecutar `scripts/02_test_connection.sql`.

Verificar que la consulta devuelve `LAB_DB1`, la versión del motor y el registro de la tabla `dbo.test_table`.

```sql
SELECT * FROM dbo.test_table;
```

Al finalizar la prueba:

```sql
DROP TABLE dbo.test_table;
```

## 7. Administración

Ejecutar desde `infra/sqlserver`:

| Comando | Descripción |
|---|---|
| `docker compose up -d` | Crear e iniciar el servicio. |
| `docker compose stop` | Detener el servicio. |
| `docker compose start` | Iniciar el servicio existente. |
| `docker compose restart` | Reiniciar el servicio. |
| `docker compose ps -a` | Consultar el estado del contenedor. |
| `docker compose logs -f sqlserver` | Consultar los registros. |
| `docker compose down` | Eliminar el contenedor, conservando el volumen. |

## 8. Persistencia

El directorio `/var/opt/mssql` se almacena en el volumen Docker `sqlserver_data`, cuyo nombre real será `sbd1-sqlserver_sqlserver_data`.

| Comando | ¿Conserva datos? |
|---|---|
| `docker compose stop` | Sí |
| `docker compose restart` | Sí |
| `docker compose down` | Sí |
| `docker compose down -v` | **No** |

Para comprobar persistencia:

```bash
docker compose down
docker compose up -d
```

Una vez listo el servidor, comprobar que sigue existiendo `LAB_DB1`.

**Advertencia:** `docker compose down -v` borra los volúmenes administrados por el proyecto y los datos de la instancia.

Modificar `MSSQL_SA_PASSWORD` en `.env` después de inicializar la instancia no modifica automáticamente la contraseña `sa` guardada en el servidor.

## 9. Problemas frecuentes

| Problema | Comprobación |
|---|---|
| Contenedor se detiene al iniciar | `docker compose logs sqlserver`; comprobar contraseña, RAM y arquitectura. |
| Puerto 1433 ocupado | Comprobar si otra instancia utiliza `1433`. |
| `Login failed for user 'sa'` | Comprobar contraseña y que corresponde al volumen persistente. |
| Error de certificado SSL en DataGrip | En desarrollo local, habilitar `trustServerCertificate` en el controlador. |
| Conexión rechazada | Confirmar `docker compose ps`, logs y host `localhost`. |
| El cliente no encuentra `LAB_DB1` | Ejecutar `01_create_database.sql` conectado a `master` y refrescar los esquemas. |

La publicación del puerto está restringida a `127.0.0.1`, por lo que está diseñada para acceso desde el mismo equipo anfitrión.

## 10. Referencias

- [Microsoft: inicio rápido con Docker](https://learn.microsoft.com/en-us/sql/linux/quickstart-install-connect-docker)
- [Microsoft: persistencia y configuración de contenedores](https://learn.microsoft.com/en-us/sql/linux/sql-server-linux-docker-container-configure)
- [Docker Compose](https://docs.docker.com/compose/)
