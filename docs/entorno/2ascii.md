---
title: "Conversión a ASCII: cpcascii"
layout: default
parent: "Entorno de desarrollo"
nav_order: 3
---

# Conversión a ASCII

Para convertir archivos BASIC de UTF-8 a ASCII uso [cpcascii] una pequeña utilidad que he escrito en Python. La usaremos para convertir un pequeño programa escrito en BASIC que cargue y ejecute el programa principal escrito en ensamblador. 

![cpcascii help message]({{ '/assets/img/cpcascii.png' | relative_url }})

Por supuesto, puedes usar otras herramientas para esta conversión si lo prefieres, o incluso escribir tu propio script para hacerlo.

{: .highlight }
Como en el caso del ensamblador, asumiremos que tenemos `cpcascii` dentro de un directorio llamado `tools/` dentro de nuestro proyecto.

[cpcascii]:https://github.com/alpgarcia/cpcascii