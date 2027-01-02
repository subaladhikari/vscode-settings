# PYENV
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

# FNM
eval "$(fnm env --use-on-cd --shell zsh)"

# COLORS
export CLICOLOR=1                          # colored output from ls
export LSCOLORS="ExGxFxdxCxegedabagacad"   # bold blue folders

# COMPLETION (colored Tab list)
autoload -Uz compinit && compinit
zstyle ':completion:*' list-colors 'di=1;34' 'ln=36' 'ex=32'

# PROMPT: user@host path (branch) node
autoload -Uz vcs_info add-zsh-hook
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats ' (%b)'
zstyle ':vcs_info:git:*' actionformats ' (%b|%a)'

prompt_info() {
  vcs_info
  node_version="$(node -v 2>/dev/null)"
}
add-zsh-hook precmd prompt_info

setopt PROMPT_SUBST
PROMPT='%F{green}%n@%m%f %F{blue}%~%f %F{71}${node_version}%f%F{yellow}${vcs_info_msg_0_}%f ❯ '

# PLUGINS (keep syntax highlighting last)
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Git: status and changes
alias gs='git status -sb'
alias ga='git add'
alias gaa='git add -A'
alias gd='git diff'
alias gds='git diff --staged'
alias gr='git restore'
alias grs='git restore --staged'

# Git: commits
alias gc='git commit'
alias gcm='git commit -m'
alias gcan='git commit --amend --no-edit'

# Git: branches
alias gb='git branch'
alias gba='git branch -a'
alias gbd='git branch -d'
alias gsw='git switch'
alias gswc='git switch -c'

# Git: remote
alias gf='git fetch --all'
alias gpl='git pull'
alias gps='git push'
alias gfp='git fetch --all && git pull'

# Git: history
alias gl='git log --oneline --decorate -15'
alias gla='git log --oneline --decorate --graph --all'

# Git: stash (includes untracked files)
alias gst='git stash push -u'
alias gstp='git stash pop'
alias gstl='git stash list'

# Navigation and VS Code
alias ..='cd ..'
alias ...='cd ../..'
alias c='clear'
alias ll='ls -lah'
alias la='ls -A'

# VS Code
alias c.='code .'
alias ccode='code ~/Code'
