#
# Aliases — sourced by .zshrc
#

# ─── Listing & navigation ────────────────────────────────────────────────────
alias ls='ls --color=auto --group-directories-first'
alias ll='ls -lAh'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias grep='grep --color=auto'

# ─── Safety nets ─────────────────────────────────────────────────────────────
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'

# ─── Git ─────────────────────────────────────────────────────────────────────
alias g='git'
alias gs='git status -sb'
alias gst='git status'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit --amend'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gsw='git switch'
alias gb='git branch'
alias gbd='git branch -d'
alias gd='git diff'
alias gds='git diff --staged'
alias gp='git push'
alias gpf='git push --force-with-lease'
alias gpl='git pull --rebase'
alias gf='git fetch --all --prune'
alias gl='git log --oneline --graph --decorate -20'
alias glog='git log --oneline --graph --decorate --all'
alias gm='git merge'
alias gr='git rebase'
alias gri='git rebase -i'
alias grc='git rebase --continue'
alias gss='git stash'
alias gsp='git stash pop'
alias gcl='git clone'
alias gcp='git cherry-pick'
alias gwip='git add --all && git commit -m "wip"'
alias gundo='git reset HEAD~1 --soft'

# ─── Misc ────────────────────────────────────────────────────────────────────
alias reload='exec zsh'
alias path='echo -e ${PATH//:/\\n}'
alias myip='curl -s https://api.ipify.org && echo'
alias ports='ss -tulanp'
