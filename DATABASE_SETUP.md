# Sistema de Biblioteca - Configuración de Base de Datos

## Estado Actual
✅ **El proyecto está listo para conectarse a MySQL**

## Requisitos Previos
- MySQL 8.0 o superior instalado y ejecutándose
- Base de datos `biblioteca_db` creada
- Usuario con acceso a la base de datos

## Configuración de MySQL

### Opción 1: Usar credenciales por defecto
Si deseas usar `root` con contraseña `root`, no necesitas hacer cambios. El archivo `application.properties` ya está configurado para esto.

### Opción 2: Usar credenciales personalizadas
Si tienes diferentes credenciales, tienes dos opciones:

#### A. Editar el archivo `application.properties`
```bash
# Abre el archivo:
src/main/resources/application.properties

# Modifica estas líneas con tus credenciales:
spring.datasource.username=tu_usuario
spring.datasource.password=tu_contraseña
```

#### B. Usar variables de entorno (recomendado para producción)
```bash
# Windows PowerShell
$env:DB_USER="tu_usuario"
$env:DB_PASSWORD="tu_contraseña"

# Luego ejecuta tu aplicación
```

## Crear la Base de Datos en MySQL

Si aún no la tienes creada, ejecuta estos comandos en MySQL:

```sql
CREATE DATABASE IF NOT EXISTS biblioteca_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Si necesitas crear un usuario específico:
CREATE USER 'biblioteca_user'@'localhost' IDENTIFIED BY 'tu_contraseña';
GRANT ALL PRIVILEGES ON biblioteca_db.* TO 'biblioteca_user'@'localhost';
FLUSH PRIVILEGES;
```

## Ejecutar la Aplicación en Desarrollo

### Con Maven (recomendado)
```bash
# En PowerShell o CMD, desde la carpeta del proyecto
cd C:\Users\user\Desktop\biblio\system

# Compilar y ejecutar
.\mvnw.cmd spring-boot:run

# La aplicación estará disponible en:
# http://localhost:8080
```

## Ejecutar Tests

### Tests con H2 (en memoria - rápido, sin MySQL)
```bash
.\mvnw.cmd clean test
```
Los tests usan automáticamente H2 en memoria (configurado en `src/test/resources/application.properties`)

## Configuración de Hibernat

### DDL Auto (schema generation)
El proyecto está configurado con `spring.jpa.hibernate.ddl-auto=update`, lo que significa:
- ✅ Las tablas se **crean automáticamente** si no existen
- ✅ Las columnas se **actualizan** si cambian las entidades
- ⚠️ **No elimina columnas** existentes (seguro)

Si necesitas recrear el esquema desde cero:
```properties
# Para desarrollo inicial:
spring.jpa.hibernate.ddl-auto=create-drop

# Para desarrollo normal:
spring.jpa.hibernate.ddl-auto=update

# Para producción:
spring.jpa.hibernate.ddl-auto=validate
```

## Entidades del Modelo (JPA)

El proyecto incluye las siguientes entidades:
- `usuarios` - Usuarios del sistema con roles y permisos
- `estudiantes` - Estudiantes registrados en la biblioteca
- `prestamos` - Registro de préstamos de libros
- `libros` - Catálogo de libros disponibles
- `autor` - Autores de los libros
- `editorial` - Editoriales de los libros
- `id_genero` - Géneros/categorías de libros
- `permisos` - Permisos asignados a usuarios
- `roles` - Roles disponibles en el sistema

### Relaciones Principales
- Un **usuario** puede tener múltiples **roles** (ManyToMany)
- Un **usuario** puede registrar múltiples **préstamos**
- Un **estudiante** puede realizar múltiples **préstamos**
- Un **libro** puede ser objeto de múltiples **préstamos**
- Un **autor** escribe múltiples **libros**
- Una **editorial** publica múltiples **libros**

## Troubleshooting

### "Access denied for user 'root'@'localhost'"
**Solución:** Verifica las credenciales en `application.properties` o usa variables de entorno.

### "Unknown database 'biblioteca_db'"
**Solución:** Crea la base de datos ejecutando el comando SQL indicado arriba.

### Hibernate no crea las tablas
**Solución:** Verifica que `spring.jpa.hibernate.ddl-auto` esté configurado en `update` o `create-drop`.

## Información de Conexión Actual

```properties
# Servidor de base de datos
URL: jdbc:mysql://localhost:3306/biblioteca_db

# Credenciales por defecto
Usuario: root
Contraseña: root

# Driver: MySQL Connector/J (incluido en pom.xml)

# Pool de conexiones: HikariCP (10 conexiones máximo)
```

## Próximos Pasos

1. ✅ Asegúrate de que MySQL está corriendo
2. ✅ Crea la base de datos `biblioteca_db`
3. ✅ Ejecuta la aplicación con `.\mvnw.cmd spring-boot:run`
4. ✅ Verifica que Hibernate crea las tablas automáticamente
5. ✅ Accede a http://localhost:8080

## Soporte

Si encuentras problemas:
1. Revisa los logs de la aplicación (contienen información detallada de errores)
2. Verifica que MySQL está ejecutándose: `mysql -u root -p`
3. Verifica que la base de datos existe: `SHOW DATABASES;`
4. Revisa que las credenciales sean correctas
