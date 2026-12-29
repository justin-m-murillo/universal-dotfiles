typeset -U path PATH

export PATH="$HOME/.local/bin:$PATH"

# Load the shared color palette (must come before anything that uses it)
source "$HOME/.config/palette/colors.sh"

# Set comments in prompt to use muted color
setopt interactive_comments

# The following lines were added by compinstall

zstyle ':completion:*' completer _expand _complete _ignored _correct _approximate
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} r:|[._-]=* r:|=*' 'r:|[._-]=* r:|=* l:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' menu select=0
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true
zstyle :compinstall filename '/home/justin/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

# Lines configured by zsh-newuser-install

HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000

# End of lines configured by zsh-newuser-install

# Initialize oh-my-posh command prompt using custom theme

eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/preset1.omp.yaml)"

# End of oh-my-posh initialization
#
# Initialize zsh highlighting

for file in \
  /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
do
  if [ -r "$file" ]; then
    source "$file"
    break
  fi
done
typeset -A ZSH_HIGHLIGHT_STYLES
# Double quotes are required here so that $UI_... is expanded
ZSH_HIGHLIGHT_STYLES[command]="fg=$UI_COMMAND,bold"               # valid commands
ZSH_HIGHLIGHT_STYLES[alias]="fg=$UI_BUILTIN,bold"                 # aliases
ZSH_HIGHLIGHT_STYLES[builtin]="fg=$UI_BUILTIN"                    # shell builtins (cd, echo)
ZSH_HIGHLIGHT_STYLES[path]="fg=$UI_FG,underline"                  # existing file paths
ZSH_HIGHLIGHT_STYLES[default]="fg=$UI_FG"                         # arguments and other text
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=$UI_STRING"      # 'strings'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=$UI_STRING"      # "strings"
ZSH_HIGHLIGHT_STYLES[comment]="fg=$UI_MUTED"                      # comments
ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=$UI_ERROR,underline"      # mistyped commands
ZSH_HIGHLIGHT_STYLES[precommand]="fg=$UI_COMMAND,underline"       # sudo
ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=$UI_BUILTIN"              # if, then, for
ZSH_HIGHLIGHT_STYLES[function]="fg=$UI_COMMAND"                   # functions
ZSH_HIGHLIGHT_STYLES[globbing]="fg=$UI_STRING"                    # *
# End of zsh highlighting

