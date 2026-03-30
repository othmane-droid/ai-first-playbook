#!/bin/bash

# AI First Playbook — Installation Script
# AI Makers — aimakers.fr

set -e

BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo ""
echo -e "${BLUE}🚀 AI First Playbook — AI Makers${NC}"
echo -e "${BLUE}=================================${NC}"
echo ""

# Detect target directory
TARGET_DIR="${1:-.}"

if [ ! -d "$TARGET_DIR/.claude" ]; then
    echo -e "${YELLOW}Création du dossier .claude/skills/ dans $TARGET_DIR${NC}"
    mkdir -p "$TARGET_DIR/.claude/skills"
fi

# Copy all skills
echo -e "${BLUE}📦 Installation des 30 skills...${NC}"

SKILL_COUNT=0
for category in .claude/skills/*/; do
    if [ -d "$category" ]; then
        for skill in "$category"*/; do
            if [ -f "$skill/SKILL.md" ]; then
                skill_name=$(basename "$skill")
                cp -r "$skill" "$TARGET_DIR/.claude/skills/"
                echo -e "  ${GREEN}✓${NC} $skill_name"
                SKILL_COUNT=$((SKILL_COUNT + 1))
            fi
        done
    fi
done

echo ""
echo -e "${BLUE}📝 Installation des templates...${NC}"

if [ -d "templates" ]; then
    mkdir -p "$TARGET_DIR/templates"
    cp templates/*.md "$TARGET_DIR/templates/" 2>/dev/null || true
    echo -e "  ${GREEN}✓${NC} 3 templates CLAUDE.md (CEO, Commercial, Marketing)"
fi

echo ""
echo -e "${BLUE}💡 Installation des prompts...${NC}"

if [ -d "prompts" ]; then
    mkdir -p "$TARGET_DIR/prompts"
    cp -r prompts/ "$TARGET_DIR/prompts/" 2>/dev/null || true
    echo -e "  ${GREEN}✓${NC} 20 prompts (Productivité, Commercial, Contenu, Analyse)"
fi

echo ""
echo -e "${GREEN}✅ Installation terminée !${NC}"
echo ""
echo -e "  ${SKILL_COUNT} skills installés"
echo -e "  3 templates CLAUDE.md"
echo -e "  20 prompts prêts à l'emploi"
echo ""
echo -e "${BLUE}Prochaines étapes :${NC}"
echo -e "  1. Copie un template CLAUDE.md à la racine de ton projet"
echo -e "     ${YELLOW}cp templates/claude-md-ceo.md ./CLAUDE.md${NC}"
echo -e "  2. Personnalise-le avec tes infos"
echo -e "  3. Lance Claude Code et essaie :"
echo -e "     ${YELLOW}/ai-first-diagnostic${NC}"
echo -e "     ${YELLOW}/quick-win-finder${NC}"
echo -e "     ${YELLOW}/proposal${NC}"
echo ""
echo -e "${BLUE}AI Makers — On rend les entreprises AI First.${NC}"
echo -e "aimakers.fr"
echo ""
