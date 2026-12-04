# Extensión de hiscores para Tecmo

Integración por J. M. Artés, 2026, con asistencia de OpenAI Codex, sobre el
núcleo de Josh Bassett y sus colaboradores. Los componentes originales
conservan sus avisos MIT. El motor añadido `rtl/jtframe_hiscore.v` conserva
la licencia GPL-3.0-or-later y los créditos de Alan Steremberg y Jim Gregory,
con adaptación previa de J. M. Artés a partir del núcleo Bagman.
La distribución de la combinación debe respetar las obligaciones GPL.

## Perfiles y alcance

| Juego | Bytes NVRAM | Validación funcional |
|---|---:|---|
| Gemini Wing | 79 | Guardado y restauración validados. |
| Rygar | 464 | Validación individual pendiente. |
| Silkworm | 132 | Validación individual pendiente. |

Los perfiles son independientes aunque compartan adaptador y RBF. El motor
comprueba las firmas de inicialización antes de restaurar, captura los rangos
y solicita la subida únicamente al detectar cambios relevantes. La apertura
del OSD inicia esa comprobación; no implica una subida incondicional.

## Diseño

El motor recibe configuración por índice 5 y guarda NVRAM por índice 6.
El adaptador adquiere el bus mediante BUSRQ/BUSAK del T80 y utiliza el mapa
de RAM seleccionado por `game_config.mem_map`. Abarca RAM de trabajo y vídeo,
conservando las transformaciones de dirección y arbitraje del GPU.
No confirma transacciones mientras `gpu_busy` impide las escrituras.
La escritura se mantiene hasta completar el acceso síncrono.

Los rangos y validadores se atribuyen a MAME `plugins/hiscore/hiscore.dat`;
la transcripción está en `support/hiscore-profiles.json`. No se han añadido
excepciones para ignorar cambios sin pruebas binarias que las justifiquen.

## Generación de perfiles

`support/generar_mra.py` genera los tres perfiles de configuración a partir de
`support/hiscore-profiles.json` y comprueba tamaños y XML. Los descriptores
se transfieren por IOCTL 5; cada perfil define la longitud exacta de su NVRAM
en IOCTL 6. La capacidad del motor es de 512 bytes y 16 descriptores.

## Documentos técnicos por juego

Consulta el [índice de puntuaciones](docs/highscores/README.md) para el diseño, los perfiles y el estado de validación individual.
