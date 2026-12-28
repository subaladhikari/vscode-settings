# Git - Status & Changes
alias gs='git status'
alias gss='git status -sb'
alias ga='git add'
alias gaa='git add -A'
alias gd='git diff'
alias gds='git diff --staged'
alias gr='git restore'
alias grs='git restore --staged'


# Git - Commits
alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit --amend'
alias gcan='git commit --amend --no-edit'


# Git - Branches
alias gb='git branch'
alias gba='git branch -a'
alias gbd='git branch -d'
alias gsw='git switch'
alias gswc='git switch -c'


# Git - Remote
alias gp='git pull'
alias gf='git fetch'
alias gfp='git fetch && git pull'
alias gfa='git fetch --all'
alias gps='git push'


# Git - History
alias gl='git log --oneline -10'
alias gla='git log --oneline --all --graph --decorate'


# Git - Stash
alias gst='git stash push'
alias gstp='git stash pop'
alias gstl='git stash list'


# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias c='clear'
alias ll='ls -lah'
alias la='ls -A'


# VS Code
alias c.='code .'
alias ccode='code ~/Code'


# Custom Git Bash prompt
update_prompt() {
  local branch="" node_version=""
  branch=$(git branch --show-current 2>/dev/null)
  [[ -n "$branch" ]] && branch=" ($branch)"
  if command -v node >/dev/null 2>&1; then
    node_version=" \[\e[38;2;51;153;51m\]$(node --version)\[\e[0m\]"
  fi
  PS1="\[\e[32m\]\u@\h\[\e[0m\] \[\e[36m\]\w\[\e[0m\]${branch}${node_version}\n\$ "
}
PROMPT_COMMAND=update_prompt
