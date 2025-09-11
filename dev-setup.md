# Configuración del Entorno de Desarrollo - Mod de Minecraft

## Requisitos del Sistema

- **Java 17 o superior** (tienes Java 21 ✅)
- **Gradle** (incluido en el proyecto ✅)
- **Minecraft 1.19.2** (se descarga automáticamente)

## Comandos Principales

### Compilar el mod

```bash
.\gradlew build
```

### Ejecutar Minecraft con el mod (cliente)

```bash
.\gradlew runClient
```

### Ejecutar servidor de prueba con el mod

```bash
.\gradlew runServer
```

### Limpiar compilaciones anteriores

```bash
.\gradlew clean
```

### Generar JAR del mod

```bash
.\gradlew remapJar
```

## Estructura del Proyecto

- `src/main/java/` - Código principal del mod
- `src/client/java/` - Código específico del cliente
- `src/main/resources/` - Recursos del mod (texturas, sonidos, etc.)
- `build/` - Archivos compilados
- `run/` - Entorno de ejecución (se crea automáticamente)

## Archivos Importantes

- `fabric.mod.json` - Metadatos del mod
- `build.gradle` - Configuración de compilación
- `gradle.properties` - Propiedades del proyecto

## Primeros Pasos

1. Ejecuta `.\gradlew runClient` para probar el mod
2. Modifica el código en `src/main/java/com/primertemplatejava/`
3. Recompila con `.\gradlew build`
4. Ejecuta nuevamente para ver los cambios

## Solución de Problemas

- Si hay errores de compilación, ejecuta `.\gradlew clean` y luego `.\gradlew build`
- Si Minecraft no inicia, verifica que Java 17+ esté instalado
- Los logs se guardan en `run/logs/`
