# ~/.config/palette/colors.sh
# Single source of truth for colors. Plain POSIX sh, so zsh and bash can both load it.
# "export" matters: it lets child programs such as oh-my-posh see the values.

# --- 1. Raw colors: the ONLY place hex codes are written -----------------
# Metals: about 90% of the screen
export PAL_VOID="#0A0D12"      # terminal background
export PAL_GUNMETAL="#2B3643"
export PAL_STEEL="#3A4858"
export PAL_TITANIUM="#4A5B6E"
export PAL_ALLOY="#93A0AE"
export PAL_CHROME="#D6DEE6"

# Signals: used sparingly
export PAL_CYAN="#3FD0E0"      # the one loud color
export PAL_ICE="#A9DCE6"
export PAL_AMBER="#F2A33A"
export PAL_RED="#FF6B78"

# --- 2. Roles: what each color MEANS. Configs use only these -------------
export UI_BG="$PAL_VOID"
export UI_FG="$PAL_CHROME"
export UI_MUTED="$PAL_ALLOY"
export UI_ACCENT="$PAL_CYAN"           # accent block, prompt symbol
export UI_ON_ACCENT="$PAL_VOID"        # text on the accent block
export UI_SURFACE="$PAL_TITANIUM"      # username/hostname chip
export UI_SURFACE_ALT="$PAL_STEEL"     # folder chip
export UI_INFO="$PAL_GUNMETAL"         # python venv chip
export UI_GIT_BG="$PAL_GUNMETAL"
export UI_GIT_FG="$PAL_AMBER"

export UI_COMMAND="$PAL_CYAN"
export UI_BUILTIN="$PAL_ICE"
export UI_STRING="$PAL_AMBER"
export UI_ERROR="$PAL_RED"             # reserved for errors, nothing else
