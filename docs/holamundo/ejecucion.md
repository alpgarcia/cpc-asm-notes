---
title: Ejecución en RVM
layout: default
parent: "Hola Mundo"
nav_order: 2
---

### Cargar el binario en Retro Virtual Machine (RVM) y ejecutarlo

1. Abre RVM y selecciona Amstrad CPC 464.
2. Abre la consola de debug, desplazate hasta el directorio del proyecto y carga el binario utilizando el comando:

    ```sh
    load bin/hola.bin ram:#4000
    ```

    {: .important }
   Indicar el bloque de memoria correcto (ram) y la dirección de carga (#4000)

3. Ejecuta el programa tecleando `CALL &4000` en el emulador. Si todo ha ido bien, deberías ver el mensaje "HOLA MUNDO CPC!" en la pantalla del emulador.

![Captura de pantalla del emulador con el mensaje "HOLA MUNDO CPC!" en pantalla tras llamar a &4000]({{ '/assets/img/hola_call.png' | relative_url }})
