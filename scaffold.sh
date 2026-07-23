#!/usr/bin/env bash
set -euo pipefail

# ─── Colors ──────────────────────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# ─── Banner ──────────────────────────────────────────────────────────────────
echo ""
echo -e "${BLUE}${BOLD}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}${BOLD}║   OpenCode SDD Template — Scaffold      ║${NC}"
echo -e "${BLUE}${BOLD}╚══════════════════════════════════════════╝${NC}"
echo ""

# ─── Find script directory ──────────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATES_DIR="$SCRIPT_DIR/templates"

if [[ ! -d "$TEMPLATES_DIR" ]]; then
  # Remote mode: download templates from GitHub
  REPO="maavcode/opencode-sdd-template"
  BRANCH="main"
  TEMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TEMP_DIR"' EXIT

  echo -e "${BLUE}Downloading templates from GitHub...${NC}"
  curl -fsSL "https://api.github.com/repos/$REPO/tarball/$BRANCH" \
    | tar -xz -C "$TEMP_DIR" --strip-components=1

  TEMPLATES_DIR="$TEMP_DIR/templates"
  if [[ ! -d "$TEMPLATES_DIR" ]]; then
    echo -e "${RED}Error: failed to download templates${NC}"
    exit 1
  fi
  echo -e "${GREEN}✓${NC} Templates downloaded"
fi

# ─── Step 1: Target directory ────────────────────────────────────────────────
echo -e "${BOLD}Where do you want to scaffold the project?${NC}"
echo ""
read -r -p "  Directory (default: current): " TARGET_DIR
TARGET_DIR="${TARGET_DIR:-$(pwd)}"

# Resolve to absolute path
TARGET_DIR="$(cd "$(dirname "$TARGET_DIR")" 2>/dev/null && pwd)/$(basename "$TARGET_DIR")" || TARGET_DIR="$(pwd)/$TARGET_DIR"

if [[ -d "$TARGET_DIR" ]] && [[ "$(ls -A "$TARGET_DIR" 2>/dev/null)" ]]; then
  echo ""
  echo -e "${YELLOW}Warning: $TARGET_DIR is not empty.${NC}"
  read -r -p "  Continue anyway? (y/n): " CONFIRM
  if [[ "$CONFIRM" != "y" && "$CONFIRM" != "Y" ]]; then
    echo -e "${RED}Aborted.${NC}"
    exit 0
  fi
fi

mkdir -p "$TARGET_DIR"

# ─── Step 2: Language ────────────────────────────────────────────────────────
echo ""
echo -e "${BOLD}Choose template language:${NC}"
echo ""
echo -e "  ${CYAN}[1]${NC} English  (en-template)"
echo -e "  ${CYAN}[2]${NC} Español  (es-template)"
echo ""
read -r -p "  Select (1/2): " LANG_CHOICE

case "$LANG_CHOICE" in
  1) TEMPLATE="en-template" ; LANG_LABEL="English" ;;
  2) TEMPLATE="es-template" ; LANG_LABEL="Español" ;;
  *) echo -e "${RED}Invalid choice. Aborted.${NC}" ; exit 1 ;;
esac

TEMPLATE_DIR="$TEMPLATES_DIR/$TEMPLATE"

if [[ ! -d "$TEMPLATE_DIR" ]]; then
  echo -e "${RED}Error: template $TEMPLATE not found at $TEMPLATE_DIR${NC}"
  exit 1
fi

echo ""
echo -e "${GREEN}✓${NC} Selected: $LANG_LABEL"

# ─── Step 3: Project info ────────────────────────────────────────────────────
echo ""

if [[ "$TEMPLATE" == "es-template" ]]; then
  read -r -p "  Nombre del proyecto: " PROJECT_NAME
  read -r -p "  Descripción breve: " PROJECT_DESC
else
  read -r -p "  Project name: " PROJECT_NAME
  read -r -p "  Short description: " PROJECT_DESC
fi

# ─── Step 4: Copy template ───────────────────────────────────────────────────
echo ""
echo -e "${BLUE}Copying template...${NC}"

rsync -a \
  --exclude='.opencode/node_modules' \
  --exclude='.opencode/package.json' \
  --exclude='.opencode/package-lock.json' \
  "$TEMPLATE_DIR"/ "$TARGET_DIR"/

# ─── Step 5: Replace placeholders ────────────────────────────────────────────
echo -e "${BLUE}Replacing placeholders...${NC}"

if [[ -n "$PROJECT_NAME" ]]; then
  # AGENTS.md
  if [[ -f "$TARGET_DIR/AGENTS.md" ]]; then
    if [[ "$TEMPLATE" == "es-template" ]]; then
      sed -i "s/\[Nombre del proyecto\]/$PROJECT_NAME/g" "$TARGET_DIR/AGENTS.md"
    else
      sed -i "s/\[Project Name\]/$PROJECT_NAME/g" "$TARGET_DIR/AGENTS.md"
    fi
  fi
fi

# ─── Step 6: Done ────────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}${BOLD}╔══════════════════════════════════════════╗${NC}"
echo -e "${GREEN}${BOLD}║   Project scaffolded successfully!      ║${NC}"
echo -e "${GREEN}${BOLD}╚══════════════════════════════════════════╝${NC}"
echo ""
echo -e "  ${BOLD}Location:${NC} $TARGET_DIR"
echo -e "  ${BOLD}Language:${NC} $LANG_LABEL"
echo ""

if [[ "$TEMPLATE" == "es-template" ]]; then
  echo -e "  ${BOLD}Archivos creados:${NC}"
  echo "    AGENTS.md"
  echo "    opencode.json"
  echo "    .opencode/"
  echo "      ├── agents/     (4 agentes)"
  echo "      ├── commands/   (5 comandos SDD + question)"
  echo "      └── sdd/        (constitución + plantillas)"
  echo ""
  echo -e "  ${BOLD}Siguientes pasos:${NC}"
  echo "    1. cd $TARGET_DIR"
  echo "    2. Abre OpenCode en este directorio"
  echo "    3. Ejecuta ${CYAN}/sdd:init${NC} para configurar el proyecto"
  echo "    4. Lee ${CYAN}.opencode/sdd/README.md${NC} para entender el flujo SDD"
else
  echo -e "  ${BOLD}Created files:${NC}"
  echo "    AGENTS.md"
  echo "    opencode.json"
  echo "    .opencode/"
  echo "      ├── agents/     (4 agents)"
  echo "      ├── commands/   (5 SDD commands + question)"
  echo "      └── sdd/        (constitution + templates)"
  echo ""
  echo -e "  ${BOLD}Next steps:${NC}"
  echo "    1. cd $TARGET_DIR"
  echo "    2. Open OpenCode in this directory"
  echo "    3. Run ${CYAN}/sdd:init${NC} to configure the project"
  echo "    4. Read ${CYAN}.opencode/sdd/README.md${NC} to understand the SDD workflow"
fi

echo ""
