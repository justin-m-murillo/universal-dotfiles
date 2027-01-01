# theme/colors.sh
# The ONLY place colors are written. Edit this, then run theme/apply.sh.
# Plain 6-digit hex, no "#": each tool's template adds its own punctuation.

# --- 1. Raw colors: what they ARE ----------------------------------------
# Moon and poppies
INK=0E0E0E
COAL=1C1C1C
ASH=8A8A8A
SILVER=C4C4C4
MOON=E8E8E8
WHITE=FFFFFF

POPPY=B3202E          # deep red: borders, fills
POPPY_LIGHT=E05A64    # readable red: text
POPPY_PALE=F0828C

AMBER=D9A25F
AMBER_PALE=EDBE82
SAGE=9DB08B
SAGE_PALE=B9CBA8
STEEL=8FA3B8
STEEL_PALE=B0C2D4
MAUVE=B58A9E
MAUVE_PALE=D0A9BA
MIST=8FB0AD
MIST_PALE=B0CCC9

# --- 2. Roles: what they are FOR -----------------------------------------
# Templates use these, so a new wallpaper usually means editing only part 1.
BG=$INK
FG=$MOON
MUTED=$ASH
ACCENT=$POPPY
ACCENT_TEXT=$POPPY_LIGHT
ON_ACCENT=$WHITE      # text sitting on top of ACCENT
WARNING=$AMBER
BORDER_ACTIVE=$POPPY
BORDER_INACTIVE=$COAL

# --- 3. Glass -------------------------------------------------------------
GLASS_PERCENT=50      # 100 is solid, 0 is invisible

# --- 4. The 16 terminal colors: normal, then bright -----------------------
TERM_0=$COAL;         TERM_8=$ASH
TERM_1=$POPPY_LIGHT;  TERM_9=$POPPY_PALE
TERM_2=$SAGE;         TERM_10=$SAGE_PALE
TERM_3=$AMBER;        TERM_11=$AMBER_PALE
TERM_4=$STEEL;        TERM_12=$STEEL_PALE
TERM_5=$MAUVE;        TERM_13=$MAUVE_PALE
TERM_6=$MIST;         TERM_14=$MIST_PALE
TERM_7=$SILVER;       TERM_15=$WHITE
