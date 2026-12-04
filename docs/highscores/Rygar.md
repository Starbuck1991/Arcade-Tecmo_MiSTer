# Rygar: perfil y validación

[Índice de puntuaciones](README.md)

## Estado comprobado

Validación funcional individual pendiente. El transporte usa perfil IOCTL 5 y NVRAM IOCTL 6: **464 bytes**.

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
