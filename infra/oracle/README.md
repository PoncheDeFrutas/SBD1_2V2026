# Oracle Database

Configuración y ejecución de Oracle Database 26ai Free mediante Docker Compose.

## 1. Requisitos previos

- Git.
- Docker Engine o Docker Desktop.
- Docker Compose.
- Oracle SQL Developer.

## 2. Configuración inicial

Desde la raíz del repositorio, ingresar al directorio:

```bash
cd infra/oracle
```

Crear una copia de `.env.example` con el nombre `.env`.

**Linux y macOS:**

```bash
cp .env.example .env
```

**Windows (PowerShell):**

```powershell
Copy-Item .env.example .env
```

Editar `.env` y establecer una contraseña propia (no reutilizar la del ejemplo):

```env
ORACLE_PWD=TuPasswordSeguro2026
```

El archivo `.env` es de uso local y no debe subirse al repositorio.

## 3. Iniciar Oracle

```bash
docker compose up -d
```

En la primera ejecución se descargará la imagen de Oracle y se inicializará la base de datos.

Consultar el estado del contenedor:

```bash
docker compose ps
```

Consultar los registros:

```bash
docker compose logs -f oracle
```

Esperar hasta que el contenedor presente el estado `healthy` o aparezca el mensaje:

```text
DATABASE IS READY TO USE!
```

Presionar `Ctrl + C` para salir de los registros sin detener el servicio.

## 4. Conexión desde SQL Developer

Crear una nueva conexión con los siguientes parámetros:

| Parámetro | Valor |
|---|---|
| Nombre | Oracle - Administrador |
| Usuario | `SYSTEM` |
| Contraseña | Definida en `.env` |
| Tipo de conexión | Básico |
| Host | `localhost` |
| Puerto | `1521` |
| Nombre del servicio | `FREEPDB1` |
| Rol | Por defecto |

Seleccionar **Nombre del servicio**, no SID.

Presionar **Probar** y, si la conexión es exitosa, presionar **Conectar**.

Para otros clientes, como DataGrip o DBeaver, se pueden utilizar los mismos parámetros de conexión.

URL JDBC:

```text
jdbc:oracle:thin:@//localhost:1521/FREEPDB1
```

## 5. Creación del usuario

Desde la conexión `SYSTEM`, abrir el script [01_create_user.sql](scripts/01_create_user.sql).

Copiar el contenido a una hoja de trabajo de SQL Developer, reemplazar la contraseña de ejemplo y ejecutar el script (F5). No guardar la contraseña personal en el archivo versionado.

Crear una segunda conexión:

| Parámetro | Valor |
|---|---|
| Nombre | Oracle - LAB |
| Usuario | `LAB_DB1` |
| Contraseña | Asignada en el script |
| Tipo de conexión | Básico |
| Host | `localhost` |
| Puerto | `1521` |
| Nombre del servicio | `FREEPDB1` |
| Rol | Por defecto |

Utilizar `SYSTEM` únicamente para tareas administrativas y `LAB_DB1` para la creación de tablas, consultas y demás operaciones.

## 6. Verificar el funcionamiento

Desde la conexión `LAB_DB1`, ejecutar el script [02_test_connection.sql](scripts/02_test_connection.sql) con F5. Ejecutarlo una sola vez desde un esquema sin la tabla `test_table`.

Comprobar que el usuario y el esquema sean `LAB_DB1` y que la PDB sea `FREEPDB1`.

Verificar que la tabla `test_table` se haya creado correctamente y que la siguiente consulta devuelva el registro insertado:

```sql
SELECT * FROM test_table;
```

## 7. Administración del servicio

Ejecutar los comandos desde el directorio `infra/oracle`.

| Comando | Descripción |
|---|---|
| `docker compose up -d` | Crear e iniciar el servicio. |
| `docker compose stop` | Detener el servicio. |
| `docker compose start` | Iniciar el servicio existente. |
| `docker compose restart` | Reiniciar el servicio. |
| `docker compose ps -a` | Consultar el estado del contenedor. |
| `docker compose logs -f oracle` | Consultar los registros. |
| `docker compose down` | Eliminar el contenedor conservando los datos. |

## 8. Persistencia de datos

Los datos de Oracle se almacenan en el volumen `oracle_data` (`sbd1-oracle_oracle_data` en Docker).

| Comando | ¿Conserva los datos? |
|---|---|
| `docker compose stop` | Sí |
| `docker compose restart` | Sí |
| `docker compose down` | Sí |
| `docker compose down -v` | No |

Para comprobar la persistencia, eliminar y volver a crear el contenedor:

```bash
docker compose down
docker compose up -d
```

Una vez disponible, conectarse nuevamente como `LAB_DB1` y consultar la tabla `test_table`.

```sql
SELECT * FROM test_table;
```

Al finalizar la comprobación, se puede eliminar la tabla de prueba:

```sql
DROP TABLE test_table;
```

**Advertencia:** `docker compose down -v` elimina el volumen y toda la información almacenada en la base de datos.

## 9. Problemas frecuentes

| Error | Solución |
|---|---|
| Docker no responde | Verificar que Docker esté iniciado. |
| `ORA-12505` | Utilizar `FREEPDB1` como nombre del servicio en lugar del SID `XE`. |
| `ORA-01005` | Verificar que se haya ingresado la contraseña. |
| `ORA-01017` | Verificar el usuario y la contraseña. |
| `ORA-12541` | Verificar que Oracle esté ejecutándose. |
| Puerto 1521 ocupado | Verificar si otro servicio está utilizando el puerto. |
| Contenedor en estado `starting` | Consultar los registros y esperar a que finalice la inicialización. |

Modificar `ORACLE_PWD` en `.env` después de inicializar la base de datos no cambia automáticamente la contraseña existente.

## 10. Referencias

- [Oracle Container Registry](https://container-registry.oracle.com/)
- [Oracle SQL Developer](https://www.oracle.com/database/sqldeveloper/)
- [Docker Compose](https://docs.docker.com/compose/)
