# Extensión de hiscores para Tecmo

Integración por J. M. Artés, 2026, con asistencia de OpenAI Codex, sobre el
núcleo de Josh Bassett y sus colaboradores. Los componentes originales
conservan sus avisos MIT. El motor añadido `rtl/jtframe_hiscore.v` conserva
la licencia GPL-3.0-or-later y los créditos de Alan Steremberg y Jim Gregory,
con adaptación previa de J. M. Artés a partir del núcleo Bagman.
La distribución de la combinación debe respetar las obligaciones GPL.

## Juegos y uso

Rygar, Gemini Wing y Silkworm comparten `Tecmo_Hiscore.rbf`, con MRA separados
`Nombre (Hiscore).mra`. Activar `Autosave Hiscores`; abrir OSD comprueba cambios
y solicita guardado. Cada MRA tiene NVRAM independiente. Capacidad: 464, 79
y 132 bytes, respectivamente. J. M. Artés confirmó el funcionamiento físico
en Gemini Wing el 4 de noviembre de 2026. Rygar y Silkworm siguen pendientes
de validación física; comparten el adaptador, pero esa prueba no los valida.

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

## Generación y compilación

Ejecutar `python support/generar_mra.py` genera los tres MRA, validando tamaños
y XML. `support/compilar_tecmo.ps1` compila con Quartus 19.1 instalado localmente,
preparando una copia de fuentes fuera de Dropbox y excluyendo salidas previas.
Los artefactos se depositan junto a la carpeta del repositorio. No se incluyen
ROM ni se modifica el comportamiento de los MRA oficiales sin configuración.

## Documentos técnicos por juego

Consulta el [índice de puntuaciones](docs/highscores/README.md) para el diseño, los perfiles y el estado de validación individual.
