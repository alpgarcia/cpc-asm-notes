---
title: Compilación con RASM
layout: default
parent: "Hola Mundo"
nav_order: 1
---

# Compilar con RASM

Ejecuta en la terminal desde la raíz del proyecto:

```
tools/rasm src/hola.asm -ob bin/hola.bin
```

| opción | descripción |
|-------|-------------|
| `-ob` | archivo de salida |

El resultado será algo parecido a:

```
Pre-processing [src/hola.asm]
Assembling
Write binary file bin/hola.bin (30 bytes)
```

Y obtendremos un nuevo archivo llamado `bin/hola.bin`, que es el binario generado a partir del código fuente ensamblador. Este binario es el que cargaremos en el emulador para ejecutar nuestro programa.

