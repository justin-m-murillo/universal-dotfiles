typeset -U path PATH

export TERM=xterm-256color
export PATH="$HOME/.local/bin:$PATH"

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

source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
ZSH_HIGHLIGHT_STYLES[command]='fg=#D7003F,bold'            # crimson, bold: valid commands
ZSH_HIGHLIGHT_STYLES[alias]='fg=#4F6A88,bold'              # slate blue, bold: aliases
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#4F6A88'                 # slate blue: shell builtins (cd, echo)
ZSH_HIGHLIGHT_STYLES[path]='fg=#E2E2E6'                    # light gray: existing file paths
ZSH_HIGHLIGHT_STYLES[default]='fg=#E2E2E6'                 # light gray: arguments and other text
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#FF0000,underline' # bright red, underlined: mistyped commands

# End of zsh highlighting
