# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
    mkdir -p "$(dirname $ZINIT_HOME)"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# source/load zinit
source "${ZINIT_HOME}/zinit.zsh"

#######################################################
# EXPORTS
#######################################################

# Disable the bell
if [[ $iatest -gt 0 ]]; then bind "set bell-style visible"; fi

# Node version manager script's
#source /usr/share/nvm/init-nvm.sh

# set up XDG folders
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

# custom folders
export LINUXTOOLBOXDIR="${HOME}/runs"

# History
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

#######################################################
# Alias
#######################################################

alias cmdr="$LINUXTOOLBOXDIR/cmdr.sh"
alias check-repo-status="${LINUXTOOLBOXDIR}/check_repo_status.sh"
#alias grayjay='(cd ~/.local/share/grayjay-web/Grayjay.Desktop-linux-x64-v17 && ./Grayjay >> /dev/null) & disown'
alias wav-to-flac="$LINUXTOOLBOXDIR/audiohelper/convertwav_to_flac.sh"
alias get_idf='source /home/cmdr/documents/electronics/esp-101/esp-idf/export.sh'

if (( $+commands[apt-get] )); then
  alias apt-get='sudo apt-get'
elif (( $+commands[pacman] )); then
  alias yayf="yay -Slq | fzf --multi --preview 'yay -Sii {1}' --preview-window=down:75% | xargs -ro yay -S"

fi

# Directory 
alias home='cd ~'
alias runs='cd ~/runs'
alias dotfiles='cd ~/dotfiles'
alias srz='cd ~/systemrelevanz'
alias notes='~/notes'
alias bd='cd "$OLDPWD"'
alias cd..='cd ..'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

# Alias's for multiple directory listing commands

alias la='ls -Alh'                # show hidden files
alias lf="ls -l | egrep -v '^d'"  # files only
# alias ldir="ls -l | egrep '^d'"   # directories only
# alias lla='ls -Al'                # List and Hidden Files
# alias las='ls -A'                 # Hidden Files

alias lr='ls -lRh'                # recursive ls
# alias lm='ls -alh |more'          # pipe through 'more'
alias ll='ls -Fls'                # long listing format
alias lw='ls -xAh'                # wide listing format
 
# alias labc='ls -lap'              # sort by alphabet
# alias lx='ls -lXBh'               # sort by extension
# alias lk='ls -lSrh'               # sort by size
# alias lc='ls -ltcrh'              # sort by change time
# alias lu='ls -lturh'              # sort by access time
# alias lt='ls -ltrh'               # sort by date

alias diskspace="du -S | sort -n -r |more"

# Aliases
alias ls='ls --color'

#######################################################
# Prompt & Plugins
#######################################################

# add Powerlevel10k terminal line
zinit ice depth=1; zinit light romkatv/powerlevel10k
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# load plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# Add in snippets
zinit snippet OMZL::git.zsh
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::archlinux
zinit snippet OMZP::aws
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found

# Load completions
autoload -Uz compinit && compinit
#eval "$(beet completion)"

zinit cdreplay -q

# Keybindings
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# pip zsh completion start
#compdef -P pip[0-9.]#
__pip() {
  compadd $( COMP_WORDS="$words[*]" \
             COMP_CWORD=$((CURRENT-1)) \
             PIP_AUTO_COMPLETE=1 $words[1] 2>/dev/null )
}
if [[ $zsh_eval_context[-1] == loadautofunc ]]; then
  # autoload from fpath, call function directly
  __pip "$@"
else
  # eval/source/. command, register function for later
  compdef __pip -P 'pip[0-9.]#'
fi
# pip zsh completion end

# Shell integrations
eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"

# Bitwarden SSH key agent config
# https://bitwarden.com/help/ssh-agent/
export SSH_AUTH_SOCK="${HOME}/.bitwarden-ssh-agent.sock"

export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
