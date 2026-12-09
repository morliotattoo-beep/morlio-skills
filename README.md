# Mis skills de Claude Code

Copia de seguridad de mis skills. Cada carpeta de `skills/` es una skill (contiene un `SKILL.md`).

## Instalar en un ordenador

```bash
git clone https://github.com/morliotattoo-beep/Morlio-skills.git
cd Morlio-skills && ./instalar.sh
```

En Windows (PowerShell), en lugar de `./instalar.sh`:

```powershell
git clone https://github.com/morliotattoo-beep/Morlio-skills.git
cd Morlio-skills; powershell -ExecutionPolicy Bypass -File .\instalar.ps1
```

Después reinicia Claude Code.

## Skills incluidas

| Skill | Para qué sirve | Origen |
|---|---|---|
| 14 skills de Superpowers (`brainstorming`, `writing-plans`, `systematic-debugging`, `test-driven-development`…) | Método de trabajo: planificar, depurar, probar | [obra/superpowers](https://github.com/obra/superpowers) |
| `humanizer` | Quita el "tono IA" de los textos | [blader/humanizer](https://github.com/blader/humanizer) |
| `prompt-optimizer` | Mejora prompts | [affaan-m/everything-claude-code](https://github.com/affaan-m/everything-claude-code) |
| `fact-checker` | Verifica datos con fuentes | [daymade/claude-code-skills](https://github.com/daymade/claude-code-skills) |
| `pptx` | Presentaciones PowerPoint | [anthropics/skills](https://github.com/anthropics/skills) |
| `frontend-slides` | Presentaciones web HTML animadas | [zarazhangrui/frontend-slides](https://github.com/zarazhangrui/frontend-slides) |
| 7 skills de UI/UX Pro Max (`ui-ux-pro-max`, `ui-styling`, `design`, `design-system`, `brand`, `banner-design`, `slides`) | Diseño de webs y apps, identidad de marca, banners | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) |
| `earshot`, `real-sound` | Efectos de sonido para webs, juegos y vídeos, y escuchar/revisar audio (necesita la herramienta `earshot`, ver abajo) | [Leonxlnx/earshot](https://github.com/Leonxlnx/earshot) (MIT) |
| `openverse-sfx` | Busca música y efectos gratis con licencia abierta en Openverse, los ajusta al vídeo y escribe los créditos | [Varnan-Tech/opendirectory](https://github.com/Varnan-Tech/opendirectory) (MIT) |
| `foley` | Pone efectos de sonido a un vídeo: sonidos CC0 de Openverse, elegidos y sincronizados con earshot | [ekcheungAI/foley-skill](https://github.com/ekcheungAI/foley-skill) (MIT) |
| `real-sfx` | Diseño de sonido para vídeos de motion con sonidos grabados reales de tu propia librería; trae 78 sonidos de interfaz CC0 | [Clipwing/skills](https://github.com/Clipwing/skills) (scripts MIT, sonidos CC0) |

Cada skill conserva la licencia de su autor original (ver archivos LICENSE dentro de cada carpeta cuando existen).

## Archivos .zip para claude.ai

En `zips/` hay un .zip por skill (menos `pptx`, que claude.ai ya trae).
Para usarlas en el chat normal de Claude: claude.ai → Configuración → Capacidades → Skills → Subir skill, y elige el .zip.
Desde el móvil o la tablet: abre el .zip en GitHub y pulsa el botón de descarga.
`earshot`, `real-sound` y `foley` necesitan el programa `earshot` instalado, así que donde mejor funcionan es en Claude Code en tu ordenador.

## earshot: instalar la herramienta

Las skills `earshot` y `real-sound` son solo las instrucciones; los sonidos los hace un programa de Python que hay que instalar aparte. Ojo: el paquete `earshot` de PyPI es otro proyecto, así que siempre se instala desde GitHub.

### En Windows

1. Instala **Python 3.10 o más nuevo** desde [python.org](https://www.python.org/downloads/windows/) y marca la casilla *Add python.exe to PATH*. También necesitas **Git** ([git-scm.com](https://git-scm.com/download/win)).
2. Abre PowerShell y ejecuta:

   ```powershell
   py -m pip install "earshot @ git+https://github.com/Leonxlnx/earshot"
   earshot make "a soft success sound" -o exito.wav
   ```

   Si PowerShell dice que no encuentra `earshot`, usa `py -m earshot ...` en su lugar.
3. Opcional, para guardar en mp3/ogg/webm y leer vídeo: instala ffmpeg con `winget install Gyan.FFmpeg` y abre una ventana nueva de PowerShell.
4. Opcional, para que Claude pueda "escuchar" audio (descarga unos 1,1 GB de modelos):

   ```powershell
   py -m pip install torch --index-url https://download.pytorch.org/whl/cpu
   py -m pip install "earshot[listen,mcp] @ git+https://github.com/Leonxlnx/earshot"
   earshot doctor --fetch
   ```

5. Opcional, como servidor MCP en Claude Code:

   ```powershell
   claude mcp add earshot --scope user -e EARSHOT_THREADS=3 -- earshot mcp
   ```

   Si Claude Code no muestra las herramientas de earshot, arráncalo con `$env:MCP_TIMEOUT=60000; claude`.

Comprueba que todo está bien con `earshot doctor`.

### En Mac o Linux

```bash
pip install "earshot @ git+https://github.com/Leonxlnx/earshot"
```

`openverse-sfx` y `foley` además necesitan ffmpeg (`winget install Gyan.FFmpeg`) y conexión a internet para buscar en Openverse, que no pide cuenta pero limita a unas 200 búsquedas al día. `openverse-sfx` necesita también `py -m pip install librosa matplotlib numpy scipy`.

Más detalles en el [README de earshot](https://github.com/Leonxlnx/earshot#readme).
