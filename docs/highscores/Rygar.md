# Rygar: perfil y validación

[Índice de puntuaciones](README.md)

Estado documental: 4 de diciembre de 2026.

## Estado comprobado

Pendiente de confirmación física individual concluyente. El primer informe se obtuvo desde el favorito oficial y no acredita el parche. Incluido en `Tecmo_Hiscore.rbf`, con MRA propio. El transporte usa perfil IOCTL 5 y NVRAM IOCTL 6: **464 bytes**.

## Rangos de memoria

Dirección/longitud en hexadecimal:

```text
C983/1C4
C023/02
C025/01
C026/01
D06C/08
```

Los validadores y rangos transcritos de MAME están en `support/hiscore-profiles.json`; `support/generar_mra.py` genera el MRA correspondiente. No se han añadido máscaras de exclusión ni retardos nuevos. El motor común admite 512 bytes y 16 descriptores.

## Acceso y límites

El adaptador adquiere el bus T80 mediante BUSRQ/BUSAK y selecciona RAM de trabajo y vídeo mediante `game_config.mem_map`. Se mantiene la transformación de dirección de tiles del GPU y se espera a que `gpu_busy` permita completar la transacción. La escritura permanece activa hasta confirmar el acceso síncrono. La pausa manual no debe impedir que finalice un ciclo pendiente.

Las particularidades de la familia, generación, licencia y atribuciones están en [la guía Tecmo](../../HISCORES.md). No es un núcleo JTFRAME: reutiliza su motor adaptado.

## Uso y persistencia

Activar `Autosave Hiscores`, terminar de introducir las iniciales cuando existan y abrir el OSD para comprobar cambios. La petición real de subida provoca `Saving`; abrir el OSD no obliga a escribir si no hay cambios. Recargar el mismo MRA permite comprobar la restauración.

MiSTer elige el archivo de `config/nvram` según el nombre real del MRA. Los accesos de favoritos deben conservar ese nombre y compartir el MRA; un alias visible no cambia el archivo de puntuaciones. Una tabla existente no demuestra por sí sola una restauración correcta.
## Validación por juego

Obtener un récord, completar las iniciales si las hay, guardar mediante OSD y recargar el mismo MRA para comprobar la tabla. Después, abrir OSD sin jugar y verificar que no guarda sin cambios. Compilar, instalar o encontrar un NVRAM no sustituye esa comprobación.
