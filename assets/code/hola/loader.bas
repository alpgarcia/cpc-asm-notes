
10 MEMORY &3fff : REM Reserva parte alta por debajo de &1200
20 MODE 1: BORDER 0 : REM (opcional) deja el modo por defecto de texto
30 LOAD "!hola.bin",&4000 : REM Carga tu binario en &1200 (ajusta el nombre)
40 CALL &4000 : REM Ejecuta tu rutina (imprime "HOLA MUNDO CPC!")
