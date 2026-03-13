---
title: "Imágenes de cinta: 2cdt"
layout: default
parent: "Entorno de desarrollo"
nav_order: 4
---

# Conversión a CDT

Para generar imágenes de cinta en formato CDT usaremos [2cdt].

Puedes compilar la herramienta 2cdt desde el código fuente:

```sh
make -j4
```

{: .important }
> Es posible que necesites editar src/2cdt.c si quieres compilar en MacOS.<br/>
> El cambio necesario es:
>```
>#ifdef __APPLE__
>        #include <sys/uio.h>
>#else
>        #include <sys/io.h>
>#endif
>```
> Fuente: [Small fix to compile on Mac OS X] ([commit])

{: .highlight }
En adelante, asumiremos que el ejecutable de 2cdt se encuentra en `tools/2cdt`.


[2cdt]: https://cpctech.cpcwiki.de/download/2cdt.zip
[Small fix to compile on Mac OS X]: https://github.com/ralferoo/cpctools/issues/2
[commit]: https://github.com/ralferoo/cpctools/commit/650bbd2ed9d930f1163f4c3af7e1c95746f12095