#
# $ZDOTDIR/.zshenv — runs for every zsh invocation (interactive or not).
# Keep it lean: env vars and tool relocations only. No prompts, no aliases.
#

# History (state, not config)
export HISTFILE="$XDG_STATE_HOME/zsh/history"
export HISTSIZE=50000
export SAVEHIST=50000

# Push misbehaving tools into XDG paths
export LESSHISTFILE="$XDG_STATE_HOME/less/history"
export NODE_REPL_HISTORY="$XDG_STATE_HOME/node/repl_history"
export PSQL_HISTORY="$XDG_STATE_HOME/psql/history"
export REDISCLI_HISTFILE="$XDG_STATE_HOME/redis/history"
export DOCKER_CONFIG="$XDG_CONFIG_HOME/docker"
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"
export WGETRC="$XDG_CONFIG_HOME/wget/wgetrc"
export GTK2_RC_FILES="$XDG_CONFIG_HOME/gtk-2.0/gtkrc"
export INPUTRC="$XDG_CONFIG_HOME/readline/inputrc"

# Existing data lives at legacy paths — keep them pointed there to avoid a
# data migration. Future re-installs can drop these into XDG_DATA_HOME.
export NVM_DIR="$HOME/.nvm"
export PYENV_ROOT="$HOME/.pyenv"

# Ensure required dirs exist (silent no-op if they do)
for _dir in \
  "$XDG_STATE_HOME/zsh" \
  "$XDG_STATE_HOME/less" \
  "$XDG_STATE_HOME/node" \
  "$XDG_STATE_HOME/psql" \
  "$XDG_STATE_HOME/redis"; do
  [ -d "$_dir" ] || mkdir -p "$_dir"
done
unset _dir

# Editors
export EDITOR="vim"
export VISUAL="$EDITOR"

# Preserve original env from the old ~/.zshenv
[ -f "$HOME/.rover/env" ] && source "$HOME/.rover/env"
