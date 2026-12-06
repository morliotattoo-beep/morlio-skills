# Mis skills de Claude Code

Copia de seguridad de mis skills. Cada carpeta de `skills/` es una skill (contiene un `SKILL.md`).

## Instalar en un ordenador

```bash
git clone https://github.com/morliotattoo-beep/Morlio-skills.git
cd Morlio-skills && ./instalar.sh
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

Cada skill conserva la licencia de su autor original (ver archivos LICENSE dentro de cada carpeta cuando existen).

## Archivos .zip para claude.ai

En `zips/` hay un .zip por skill (menos `pptx`, que claude.ai ya trae).
Para usarlas en el chat normal de Claude: claude.ai → Configuración → Capacidades → Skills → Subir skill, y elige el .zip.
Desde el móvil o la tablet: abre el .zip en GitHub y pulsa el botón de descarga.
