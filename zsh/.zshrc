[[ -o interactive ]] || return
(( $+commands[hyfetch] )) && hyfetch

# ── Environment ──────────────────────────────────────
export EDITOR=nvim VISUAL=nvim
export MANROFFOPT="-c"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
path+=("$HOME/.local/bin" "$HOME/.cargo/bin")

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt share_history hist_ignore_all_dups hist_ignore_space no_flow_control

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

bindkey -e # without this, zsh sees EDITOR=nvim and turns on vi keys
bindkey -s '^f' 'zi\n'

# ── NixOS ────────────────────────────────────────────
alias rebuild='sudo nixos-rebuild switch --flake /etc/nixos'
alias update='sudo nix flake update --flake /etc/nixos && rebuild'
alias rollback='sudo nixos-rebuild switch --rollback'

# ── Files ────────────────────────────────────────────
alias cp='cp -i'
alias mv='mv -i'
alias rm='trash -v'
alias mkdir='mkdir -p'
alias cat='bat'
alias tree='tree -CAhF --dirsfirst'
alias treed='tree -CAFd'
alias open='xdg-open'
alias grep='rg'

alias la='ls -aFh --color=auto'
alias ls='ls -l'
alias la='ls -la'
alias lt='ls -ltr' # newest last
alias lk='ls -lSr' # biggest last
alias lf="ls -l | grep -v '^d'"
alias ldir="ls -l | grep '^d'"

alias mx='chmod a+x'
alias 400='chmod 400'
alias 644='chmod 644'
alias 755='chmod 755'

# ── Navigation ───────────────────────────────────────
alias home='cd ~'
alias bd='cd "$OLDPWD"'
alias cd..='cd ..'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias school='cd ~/Documents/laguardia/Schoolwork'
alias nasmnt='cd /mnt/nas'

# ── Shortcuts ────────────────────────────────────────
alias clc='wl-copy'
alias clp='wl-paste'
alias vi='nvim' vim='nvim' nv='nvim'
alias svi='sudoedit'
alias cls='clear'
alias da='date "+%Y-%m-%d %A %T %Z"'
alias grep='grep --color=auto'
alias ping='ping -c 10'
alias proxmox='ssh root@10.1.2.20 -i ~/.ssh/proxmox/proxmoxkey'

# ── System ───────────────────────────────────────────
alias topcpu='ps -eo pcpu,pid,user,args --sort=-pcpu | head -11'
alias openports='sudo ss -tulpn'
alias folders='du -h --max-depth=1 | sort -h'
alias mountedinfo='df -hT'

# ── Functions ────────────────────────────────────────
chpwd() { ls } # runs after cd, z and zi

h() { fc -l 1 | grep -i -- "$*" }
p() { ps aux | grep -i -- "$*" }
f() { find . -iname "*$1*" }
ftext() { rg -in --color=always -- "$1" | less -R }

mkdirg() { mkdir -p "$1" && cd "$1" }
cpg() { cp "$1" "$2" && [[ -d "$2" ]] && cd "$2" }
mvg() { mv "$1" "$2" && [[ -d "$2" ]] && cd "$2" }

up() {
  local d=""
  repeat ${1:-1} d+="../"
  cd "$d"
}

gcom() { git add . && git commit -m "$1" }
lazyg() { gcom "$1" && git push }

whatsmyip() {
  echo "Internal:"
  ip -4 -br addr show scope global
  echo "External: $(curl -4 -s ifconfig.me)"
}

extract() {
  local a
  for a in "$@"; do
    case "$a" in
      *.tar.*|*.tar|*.tgz|*.tbz2) tar xvf "$a" ;;
      *.zip|*.7z|*.rar) 7z x "$a" ;;
      *.gz) gunzip "$a" ;;
      *.bz2) bunzip2 "$a" ;;
      *) echo "don't know how to extract '$a'" ;;
    esac
  done
}

# ── Prompt ───────────────────────────────────────────
fastfetch #-l nixos_old_small
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
