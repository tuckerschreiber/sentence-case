#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo ""
echo -e "${CYAN}sentence-case setup${NC}"
echo "Enforce sentence case in UI copy across your AI tools."
echo ""

# ── Tool selection ────────────────────────────────────────────────────────────

echo "Which AI tool are you setting this up for?"
echo "  1) Claude Code"
echo "  2) Cursor"
echo "  3) GitHub Copilot"
echo "  4) Windsurf"
echo "  5) Aider"
echo "  6) Continue.dev"
echo "  7) Other (copies INSTRUCTIONS.md to a path you specify)"
echo ""
read -rp "Enter number [1-7]: " tool_choice

# ── Scope selection ───────────────────────────────────────────────────────────

case "$tool_choice" in
  1)
    echo ""
    echo "Install for:"
    echo "  1) This project (.claude/skills/)"
    echo "  2) All projects globally (~/.claude/skills/)"
    read -rp "Enter number [1-2]: " scope_choice
    ;;
  2|3|4|5|6)
    echo ""
    echo -e "${YELLOW}Note: This tool only supports project-level config.${NC}"
    scope_choice=1
    ;;
  7)
    echo ""
    read -rp "Enter destination path for INSTRUCTIONS.md: " custom_path
    ;;
esac

# ── Install ───────────────────────────────────────────────────────────────────

install_file() {
  local src="$1"
  local dest="$2"
  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
  echo -e "${GREEN}✓${NC} Installed to $dest"
}

case "$tool_choice" in
  1) # Claude Code
    if [ "$scope_choice" = "2" ]; then
      dest="$HOME/.claude/skills/sentence-case/SKILL.md"
    else
      dest="$(pwd)/.claude/skills/sentence-case/SKILL.md"
    fi
    install_file "$SCRIPT_DIR/SKILL.md" "$dest"
    ;;

  2) # Cursor
    dest_dir="$(pwd)/.cursor/rules"
    install_file "$SCRIPT_DIR/formats/cursor.mdc" "$dest_dir/sentence-case.mdc"
    ;;

  3) # GitHub Copilot
    dest="$(pwd)/.github/copilot-instructions.md"
    if [ -f "$dest" ]; then
      echo ""
      echo -e "${YELLOW}$dest already exists.${NC}"
      read -rp "Append sentence-case rules to it? [y/N]: " confirm
      if [[ "$confirm" =~ ^[Yy]$ ]]; then
        echo "" >> "$dest"
        echo "---" >> "$dest"
        echo "" >> "$dest"
        cat "$SCRIPT_DIR/formats/copilot.md" >> "$dest"
        echo -e "${GREEN}✓${NC} Appended to $dest"
      else
        echo "Skipped."
      fi
    else
      install_file "$SCRIPT_DIR/formats/copilot.md" "$dest"
    fi
    ;;

  4) # Windsurf
    dest="$(pwd)/.windsurf/rules/sentence-case.md"
    install_file "$SCRIPT_DIR/formats/windsurf.md" "$dest"
    ;;

  5) # Aider
    dest="$(pwd)/CONVENTIONS.md"
    if [ -f "$dest" ]; then
      echo ""
      echo -e "${YELLOW}$dest already exists.${NC}"
      read -rp "Append sentence-case rules to it? [y/N]: " confirm
      if [[ "$confirm" =~ ^[Yy]$ ]]; then
        echo "" >> "$dest"
        echo "---" >> "$dest"
        echo "" >> "$dest"
        cat "$SCRIPT_DIR/INSTRUCTIONS.md" >> "$dest"
        echo -e "${GREEN}✓${NC} Appended to $dest"
      else
        echo "Skipped."
      fi
    else
      install_file "$SCRIPT_DIR/INSTRUCTIONS.md" "$dest"
    fi
    echo ""
    echo "Add this to your .aider.conf.yml:"
    echo -e "${CYAN}  read: CONVENTIONS.md${NC}"
    ;;

  6) # Continue.dev
    dest="$(pwd)/.continue/rules/sentence-case.md"
    install_file "$SCRIPT_DIR/INSTRUCTIONS.md" "$dest"
    ;;

  7) # Custom path
    install_file "$SCRIPT_DIR/INSTRUCTIONS.md" "$custom_path"
    ;;

  *)
    echo "Invalid choice. Exiting."
    exit 1
    ;;
esac

# ── Optional config ───────────────────────────────────────────────────────────

echo ""
read -rp "Create a .sentence-case.md config file for team exceptions? [y/N]: " create_config
if [[ "$create_config" =~ ^[Yy]$ ]]; then
  config_path="$(pwd)/.sentence-case.md"
  cat > "$config_path" <<'EOF'
# Sentence Case Exceptions

## Brand names (always preserve)
# - YourBrand

## Deliberate title case (team decision)
# - "Get Started" — primary CTA, brand choice

## Feature names treated as proper nouns
# - Advanced Analytics
EOF
  echo -e "${GREEN}✓${NC} Created $config_path — edit it to add your exceptions"
fi

echo ""
echo -e "${GREEN}Done.${NC} Your AI tool will now enforce sentence case in UI copy."
echo ""
