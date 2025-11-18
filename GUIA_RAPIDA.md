# GUÍA RÁPIDA - Sistema de Biblioteca

## ✅ Estado del Proyecto
**LISTO PARA CONECTAR A MYSQL**

## 🚀 Inicio Rápido (5 pasos)

### Paso 1: Crear la Base de Datos
Abre MySQL y ejecuta:
```bash
mysql -u root -p < create_database.sql
```
O en MySQL Workbench, copia el contenido de `create_database.sql` y ejecuta.

### Paso 2: Verificar la Conexión
Edita `src/main/resources/application.properties` si necesitas cambiar credenciales:
```properties
spring.datasource.username=tu_usuario
spring.datasource.password=tu_contraseña
```

### Paso 3: Compilar (opcional, se hace automáticamente)
```bash
.\mvnw.cmd clean compile
```

### Paso 4: Ejecutar Tests
```bash
.\mvnw.cmd test
```
✓ Los tests usan H2 en memoria (sin necesidad de MySQL)

### Paso 5: Ejecutar la Aplicación
```bash
.\mvnw.cmd spring-boot:run
```
Luego abre: **http://localhost:8080**

## 🔧 Configuración Actual

### Archivo: `src/main/resources/application.properties`
```
URL MySQL:        jdbc:mysql://localhost:3306/biblioteca_db
Usuario (defecto): root
Contraseña:       root
Driver:           MySQL Connector/J
```

### Archivo: `src/test/resources/application.properties`
```
URL Tests:        jdbc:h2:mem:testdb (base de datos en memoria)
Usuario:          sa
Contraseña:       (ninguna)
```

## 📋 Entidades (Tablas del Modelo)

| Tabla | Descripción |
|-------|------------|
| `usuarios` | Usuarios del sistema |
| `roles` | Roles disponibles |
| `usuario_roles` | Asignación usuarios-roles |
| `estudiantes` | Estudiantes registrados |
| `libros` | Catálogo de libros |
| `autores` | Autores de los libros |
| `editoriales` | Editoriales |
| `generos` | Categorías de libros |
| `préstamos` | Registro de préstamos |
| `permisos` | Permisos del sistema |

## 🛠️ Tareas Comunes

### Cambiar Credenciales de Base de Datos
Opción A - Editar archivo:
```bash
nano src/main/resources/application.properties
# Modifica: spring.datasource.username y spring.datasource.password
```

Opción B - Variables de entorno (PowerShell):
```bash
$env:DB_USER="tu_usuario"
$env:DB_PASSWORD="tu_contraseña"
```

### Regenerar Esquema de Base de Datos
En `application.properties`, cambia:
```properties
spring.jpa.hibernate.ddl-auto=create-drop  # Elimina y crea de nuevo
```
Luego reinicia la aplicación.

### Ver Logs SQL (para debugging)
En `application.properties`:
```properties
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
```

### Acceder a Consola H2 (tests)
Cuando ejecutes tests, H2 estará disponible en:
**http://localhost:8080/h2-console**
- JDBC URL: `jdbc:h2:mem:testdb`
- Usuario: `sa`
- Contraseña: (dejar en blanco)

## ⚠️ Troubleshooting

### Error: "Access denied for user 'root'@'localhost'"
**Causa**: Credenciales incorrectas
**Solución**: Verifica usuario y contraseña en `application.properties`

### Error: "Unknown database 'biblioteca_db'"
**Causa**: Base de datos no existe
**Solución**: Ejecuta `create_database.sql` en MySQL

### Error: "Table 'biblioteca_db.tabla' doesn't exist"
**Causa**: Hibernno creó las tablas
**Solución**: Verifica `spring.jpa.hibernate.ddl-auto=update` en `application.properties`

### La aplicación es muy lenta al iniciar
**Normal** - La primera ejecución genera DDL y crea índices (toma 15-30 segundos)

## 📚 Archivos Importantes

- `pom.xml` - Dependencias y configuración Maven
- `src/main/resources/application.properties` - Configuración principal
- `src/test/resources/application.properties` - Configuración de tests
- `src/main/java/com/biblioteca/system/Entity/` - Entidades JPA
- `DATABASE_SETUP.md` - Guía detallada de configuración
- `create_database.sql` - Script SQL para crear base de datos
- `setup-and-run.ps1` - Script de setup (PowerShell)

## 💡 Consejos

1. **Mantén MySQL ejecutándose** - Necesario para ejecutar la aplicación
2. **Los tests no necesitan MySQL** - Usan H2 automáticamente
3. **Editar entidades** - Los cambios se sincronizan automáticamente con la BD
4. **Backup de datos** - Realiza backups de la BD `biblioteca_db` regularmente

## 🎯 Próximos Pasos

1. ✅ Asegúrate MySQL está ejecutándose
2. ✅ Ejecuta `create_database.sql`
3. ✅ Inicia la aplicación con `.\mvnw.cmd spring-boot:run`
4. ✅ Verifica en http://localhost:8080
5. ✅ Usa las credenciales de ejemplo:
   - Usuario: `admin` / Contraseña: `admin123`
   - Usuario: `bibliotecario` / Contraseña: `biblioteca123`

## 📞 Soporte Rápido

Para más información, consulta:
- `DATABASE_SETUP.md` - Guía detallada
- `create_database.sql` - Schema completo
- Logs de la aplicación - Contienen mensajes de error detallados

¡Sistema listo para usar! 🚀
