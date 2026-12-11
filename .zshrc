# envs
export ASEPRITE_BIN="aseprite"
export DEV="$HOME/dev"
export DOTFILES_CONFIG="$DEV/dotfiles"
export EDITOR="nvim"
export GODOT_BIN="godot"
export HISTTIMEFORMAT="%d/%m/%y %T "
export JUST_COMMAND_COLOR='green'
export PATH=~/.local/bin:$PATH
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
export XDG_CONFIG_HOME="$HOME/.config"
export ZOXIDE_CMD_OVERRIDE="cd"
export ZSH="$HOME/.oh-my-zsh"
export ZSH_CUSTOM="$HOME/.config/oh-my-zsh"

# plugins
plugins=(
    alias-finder
    aliases
    fzf-tab
    git
    gitweb
    starship
    zoxide
    zsh-autosuggestions
    zsh-syntax-highlighting
)

fpath+=$ZSH_CUSTOM/plugins/zsh-completions/src
fpath+=$ZSH_CUSTOM/completions

source "$ZSH"/oh-my-zsh.sh

# keybindings
bindkey -e
bindkey -s '^Xc' 'git commit -m ""\C-b'

# completion styling
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu no
zstyle ':completion:*:git-checkout:*' sort false
zstyle ':fzf-tab:*' fzf-flags --color=fg:1,fg+:2 --bind=tab:accept
zstyle ':fzf-tab:*' use-fzf-default-opts yes
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':omz:plugins:alias-finder' autoload yes
zstyle ':omz:plugins:alias-finder' cheaper yes
zstyle ':omz:plugins:alias-finder' exact yes
zstyle ':omz:update' verbose minimal

# aliases
alias c="clear"
alias dev="cd $DEV"

# global aliases
alias -g C='| wl-copy'

# suffix aliases
alias -s gd='$GODOT_BIN'
alias -s aseprite='$ASEPRITE_BIN'
alias -s gdshader='$GODOT_BIN'
alias -s json='$EDITOR'
alias -s md='bat'
alias -s tres='$GODOT_BIN'
alias -s tscn='$GODOT_BIN'

# edit command buffer
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

# commands
source "$ZSH_CUSTOM/commands/update-dependencies.sh"

# catppuccin_mocha-zsh-syntax-highlighting
source ~/.zsh/catppuccin_mocha-zsh-syntax-highlighting.zsh

# just
source <(just --completions=zsh)

# Load completions
autoload -Uz compinit && compinit

# fzf
source ~/.config/fzf/catppuccin-fzf-mocha.sh
source <(fzf --zsh)

