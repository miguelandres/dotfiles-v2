#!/bin/zsh

# Determine the best available font (Berkeley Mono Nerd Font with fallback to MesloLG Nerd Font)
FONT_NAME="BerkeleyMonoNerdFontComplete-Regular"

if ! (fc-list : family | grep -i "Berkeley" > /dev/null 2>&1 ||
  find "$HOME/Library/Fonts" "/Library/Fonts" -name "*Berkeley*Nerd*" -o -name "*BerkeleyMono*" > /dev/null 2>&1); then
  # Fallback to MesloLG Nerd Font
  FONT_NAME="MesloLGSNFM-Regular"
  if ! (fc-list : family | grep -i "MesloLGS" > /dev/null 2>&1 ||
    find "$HOME/Library/Fonts" "/Library/Fonts" -name "*MesloLGS*" > /dev/null 2>&1); then
    if fc-list : family | grep -i "MesloLGL" > /dev/null 2>&1 ||
      find "$HOME/Library/Fonts" "/Library/Fonts" -name "*MesloLGL*" > /dev/null 2>&1; then
      FONT_NAME="MesloLGLNFM-Regular"
    fi
  fi
fi

# Apply font to Terminal.app (all profiles)
osascript "$(dirname "$0")/set_terminal_font.applescript" "$FONT_NAME"
