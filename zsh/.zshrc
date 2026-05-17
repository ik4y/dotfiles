#
# $ZDOTDIR/.zshrc — interactive shell config.
#

# ─── History behavior ────────────────────────────────────────────────────────
setopt HIST_IGNORE_ALL_DUPS    # drop older duplicate entries
setopt HIST_REDUCE_BLANKS      # trim superfluous whitespace
setopt HIST_VERIFY             # don't run !! immediately on expansion
setopt SHARE_HISTORY           # share history across sessions
setopt EXTENDED_HISTORY        # record timestamps

# ─── Directory navigation ────────────────────────────────────────────────────
setopt AUTO_CD                 # `..` runs `cd ..`
setopt AUTO_PUSHD              # cd pushes onto the dir stack
setopt PUSHD_IGNORE_DUPS

# ─── Completion (cache in XDG_CACHE_HOME) ────────────────────────────────────
autoload -Uz compinit
ZSH_COMPDUMP="$XDG_CACHE_HOME/zsh/zcompdump-${ZSH_VERSION}"
# Only regenerate the dump once per day; skip security check (-C) on cache hits
if [[ -f "$ZSH_COMPDUMP" && $(date +%j) == $(date -r "$ZSH_COMPDUMP" +%j 2>/dev/null) ]]; then
  compinit -C -d "$ZSH_COMPDUMP"
else
  compinit -d "$ZSH_COMPDUMP"
fi
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'  # case-insensitive
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# ─── Vi mode ─────────────────────────────────────────────────────────────────
bindkey -v
export KEYTIMEOUT=1            # 100ms timeout between Esc and the next key

# Tell starship the keymap on every change so the prompt indicator updates.
function zle-keymap-select { zle reset-prompt }
function zle-line-init     { zle -K viins; zle reset-prompt }
zle -N zle-keymap-select
zle -N zle-line-init

# Sane vi-mode bindings (history search still works in INSERT mode)
bindkey '^R' history-incremental-search-backward
bindkey '^P' up-line-or-history
bindkey '^N' down-line-or-history
bindkey '^A' beginning-of-line
bindkey '^E' end-of-line
bindkey '^?' backward-delete-char    # backspace works after returning from NORMAL
bindkey -M viins 'jk' vi-cmd-mode    # quick escape

# ─── Aliases ─────────────────────────────────────────────────────────────────
[ -f "$ZDOTDIR/aliases.zsh" ] && source "$ZDOTDIR/aliases.zsh"

# ─── Plugins (apt-installed, system paths) ───────────────────────────────────
# zsh-autosuggestions: greyed-out suggestions from history
if [ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
  source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#565f89'   # tokyonight comment grey
fi

# zsh-syntax-highlighting must be sourced last (after all widgets are set up)
if [ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
  source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# ─── Tool integrations ───────────────────────────────────────────────────────
# nvm — lazy-loaded on first use of nvm/node/npm/npx to avoid ~500ms startup cost
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
nvm() { unfunction nvm node npm npx 2>/dev/null; [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"; [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"; nvm "$@" }
node() { unfunction nvm node npm npx 2>/dev/null; [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"; node "$@" }
npm()  { unfunction nvm node npm npx 2>/dev/null; [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"; npm  "$@" }
npx()  { unfunction nvm node npm npx 2>/dev/null; [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"; npx  "$@" }

# Docker Desktop socket (preserved from old .zshrc — needed by SAM CLI)
export DOCKER_HOST="unix://$HOME/.docker/desktop/docker.sock"

# pyenv
if [ -d "$PYENV_ROOT/bin" ]; then
  export PATH="$PYENV_ROOT/bin:$PATH"
  eval "$(pyenv init -)"
fi

# ─── Greeting + prompt ───────────────────────────────────────────────────────
command -v pfetch >/dev/null && pfetch

# Starship prompt (Tokyo Night palette + vim mode indicator + git status)
eval "$(starship init zsh)"
