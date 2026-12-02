#!/bin/bash
# Copia todas las skills de este repo a ~/.claude/skills (uso global en Claude Code)
cd "$(dirname "$0")"
mkdir -p ~/.claude/skills
cp -r skills/* ~/.claude/skills/
echo "Skills instaladas en ~/.claude/skills"
