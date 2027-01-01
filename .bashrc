# Git
alias gs='git status'
alias gss='git status -sb'
alias ga='git add'
alias gaa='git add -A'
alias gd='git diff'
alias gds='git diff --staged'
alias gr='git restore'
alias grs='git restore --staged'
alias gc='git commit'
alias gcm='git commit -m'
alias gb='git branch'
alias gba='git branch -a'
alias gbd='git branch -d'
alias gsw='git switch'
alias gswc='git switch -c'
alias gp='git pull'
alias gf='git fetch'
alias gps='git push'
alias gfp='git fetch && git pull'

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias c='clear'
alias ll='ls -lah'
alias la='ls -A'

# VS Code
alias c.='code .'
alias ccode='code "$HOME/Code"'

# Custom Git Bash prompt
update_prompt() {
  local muted='\[\e[38;2;130;139;184m\]'
  local blue='\[\e[38;2;122;162;247m\]'
  local purple='\[\e[38;2;187;154;247m\]'
  local green='\[\e[38;2;158;206;106m\]'
  local reset='\[\e[0m\]'

  git_branch=$(git branch --show-current 2>/dev/null)
  node_version=$(node --version 2>/dev/null)

  PS1="${muted}\u@\h ${blue}\w"
  [[ -n "$git_branch" ]] && PS1+="${purple}"' (${git_branch})'
  [[ -n "$node_version" ]] && PS1+="${green}"' ${node_version}'
  PS1+="${reset}"'\n\$ '
}

PROMPT_COMMAND=update_prompt
