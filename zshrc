# ~/.zshrc

# --- PATH: also look in ~/.local/bin, where oh-my-posh is installed ---
typeset -U path PATH
export PATH="$HOME/.local/bin:$PATH"

# --- History ---
HISTFILE="$HOME/.histfile"
HISTSIZE=10000
SAVEHIST=10000
setopt share_history        # every terminal shares one history
setopt hist_ignore_dups     # don't save the same command twice in a row
setopt interactive_comments # allow # comments at the prompt

# --- Tab completion ---
autoload -Uz compinit
compinit
zstyle ':completion:*' menu select                      # choose with arrow keys
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'     # ignore capitalization

# --- Prompt (made by theme/apply.sh) ---
if command -v oh-my-posh >/dev/null && [[ -r ~/.config/oh-my-posh/prompt.omp.yaml ]]; then
  eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/prompt.omp.yaml)"
fi

# --- Colors while typing. Keep this last ---
[[ -r ~/.config/zsh/colors.zsh ]] && source ~/.config/zsh/colors.zsh
for file in \
  /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
do
  if [[ -r "$file" ]]; then   # Arch uses the first path, Debian and Ubuntu the second
    source "$file"
    break
  fi
done
unset file
