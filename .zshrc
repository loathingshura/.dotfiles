# ─── environment ──────────────────────────────────────────────────────────────
export ZSH="$HOME/.oh-my-zsh"
export EDITOR="nvim"
export VISUAL="nvim"
export LC_TIME=en_US.UTF-8
export XCURSOR_SIZE=24
export XCURSOR_THEME=MaterialDark
export ENABLE_CORRECTION="false"
export XAUTHORITY="/run/user/1000/gdm/Xauthority"


# ─── options ──────────────────────────────────────────────────────────────────
HISTSIZE=10000
SAVEHIST=10000
setopt AUTO_CD INTERACTIVE_COMMENTS
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_VERIFY
zstyle ':completion:*' menu select


# ─── oh-my-zsh ────────────────────────────────────────────────────────────────
plugins=(
  sudo
  zsh-autosuggestions
  gitignore
  vi-mode
)
source "$ZSH/oh-my-zsh.sh"

bindkey '^S' autosuggest-accept


# ─── prompt ───────────────────────────────────────────────────────────────────
eval "$(starship init zsh)"


# ── functions ────────────────────────────────────────────────────────────────
function backup() {
    cp "$1" "$1.bak"
}

# ── docker autocomplete ───────────────────────────────────────────────────────
FPATH="$HOME/.docker/completions:$FPATH"
autoload -Uz compinit
compinit

# ─── aliases ──────────────────────────────────────────────────────────────────
## ─ [ apps ] ─────────────────────────────────────────────────
alias v='nvim'
alias r='ranger'
alias z='zathura'
alias t=$'tmux new -A -s r && "i3-msg \'title_format \"r\"\'"'
alias p="bash ~/scripts/tmux-r.sh"
alias focus='sudo ultrafocus'
alias volume='pulsemixer'


## ─ [ navigation ] ───────────────────────────────────────────
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias -- -='cd -'
alias books='cd $HOME/books/'
alias notes='cd $HOME/notes/me/'


## ─ [ files and listing ] ────────────────────────────────────
alias l='eza -l --group-directories-first --color=auto'
alias ls='eza -l --group-directories-first --color=auto'
alias la='eza -la --color=always --group-directories-first --icons=always $@'
alias lt='eza -aT --color=always --group-directories-first --icons=always $@ | more'
alias mv='mv -iv'
alias clip='xclip -selection clipboard'
alias find='fd'


## ─ [ git ] ──────────────────────────────────────────────────
alias config='/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME'
alias gl='git --no-pager log -n 10 --oneline --graph --parents --all'
alias dtsave='git -C ~/dotfiles add . && git -C ~/dotfiles commit -m "saving alterations" && git -C ~/dotfiles push'
alias dtsync='git -C ~/dotfiles pull'


## ─ [ shell/system ] ─────────────────────────────────────────
alias c="clear"
alias history='fc -li 1'
alias please='sudo $(fc -ln -1)'
alias zzz='systemctl suspend'
alias day='date +%d/%m/%y'
alias w='curl "wttr.in/?0TQ" -s --compressed'
alias dud='du -d 1 -h'


## ─ [ packages ] ─────────────────────────────────────────────
alias pupdate='sudo paru -Syu'
alias prmpkg="sudo paru -Rsn"
alias cleanch="sudo paru -Scc"


## ─ [ servers ] ──────────────────────────────────────────────
alias server='sudo nohup jellyfin -d /mnt/media/jellyfin > /tmp/jellyfin.log 2>&1 &'


## ─ [ display ] ──────────────────────────────────────────────
alias c300='xrandr --output DP-4 --mode 1920x1080 --rate 300'
alias fhd120='xrandr --output DP-4 --mode 1920x1080 --rate 120'


## ─ [ vms ] ──────────────────────────────────────────────────
alias kali='virsh -c qemu:///system start debian12 && nohup virt-viewer -c qemu:///system debian12 >/dev/null 2>&1'
alias dkali='virsh -c qemu:///system shutdown debian12 >/dev/null 2>&1'


# fzf integration
source <(fzf --zsh)
