# Silkworm: perfil y validación

[Índice de puntuaciones](README.md)

## Estado comprobado

Validación funcional individual pendiente; el resultado de Gemini Wing no valida este juego. El transporte usa perfil IOCTL 5 y NVRAM IOCTL 6: **132 bytes**.

## Rangos de memoria

Dirección/longitud en hexadecimal:

```text
D262/64
C848/18
D54E/04
D572/04
```

Los validadores y rangos transcritos de MAME están en `support/hiscore-profiles.json`; `support/generar_mra.py` genera el MRA correspondiente. No se han añadido máscaras de exclusión ni retardos nuevos. El motor común admite 512 bytes y 16 descriptores.

## Acceso y límites

El adaptador adquiere el bus T80 mediante BUSRQ/BUSAK y selecciona RAM de trabajo y vídeo mediante `game_config.mem_map`. Se mantiene la transformación de dirección de tiles del GPU y se espera a que `gpu_busy` permita completar la transacción. La escritura permanece activa hasta confirmar el acceso síncrono. La pausa manual no debe impedir que finalice un ciclo pendiente.

Las particularidades de la familia, generación, licencia y atribuciones están en [la guía Tecmo](../../HISCORES.md). No es un núcleo JTFRAME: reutiliza su motor adaptado.
