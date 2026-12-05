# Path to your oh-my-zsh configuration.
ZSH=$HOME/.oh-my-zsh

HISTSIZE=10000
SAVEHIST=10000

# Set name of the theme to load.
# Look in ~/.oh-my-zsh/themes/
# Optionally, if you set this to "random", it'll load a random theme each
# time that oh-my-zsh is loaded.
ZSH_THEME="bchase"

# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Set to this to use case-sensitive completion
# CASE_SENSITIVE="true"

# Comment this out to disable bi-weekly auto-update checks
# DISABLE_AUTO_UPDATE="true"

# Uncomment to change how often before auto-updates occur? (in days)
# export UPDATE_ZSH_DAYS=13

# Uncomment following line if you want to disable colors in ls
# DISABLE_LS_COLORS="true"

# Uncomment following line if you want to disable autosetting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment following line if you want to disable command autocorrection
# DISABLE_CORRECTION="true"

# Uncomment following line if you want red dots to be displayed while waiting for completion
# COMPLETION_WAITING_DOTS="true"

# Uncomment following line if you want to disable marking untracked files under
# VCS as dirty. This makes repository status check for large repositories much,
# much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)

# # append completions to fpath
# fpath=(${ASDF_DATA_DIR:-$HOME/.asdf}/completions $fpath)
# # initialise completions with ZSH's compinit
# autoload -Uz compinit && compinit

export ASDF_DATA_DIR="/home/bosco/.asdf"
export PATH="${ASDF_DATA_DIR}/bin:$PATH"
export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"

plugins=(git gh asdf)

source $ZSH/oh-my-zsh.sh

# Customize to your needs...
export PATH=$PATH:/usr/local/heroku/bin:/opt/android-sdk/platform-tools:/opt/android-sdk/tools:/home/bosco/.elixir/bin:/home/bosco/.rvm/gems/ruby-1.9.3-p392/bin:/home/bosco/.rvm/gems/ruby-1.9.3-p392@global/bin:/home/bosco/.rvm/rubies/ruby-1.9.3-p392/bin:/home/bosco/.rvm/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games


# RVM
[[ -s "$HOME/.rvm/scripts/rvm" ]] && . "$HOME/.rvm/scripts/rvm"

# aliases
if [ -f ~/.bash_aliases ]; then
  . ~/.bash_aliases
fi
if [ -f ~/.personal_aliases ]; then
  . ~/.personal_aliases
fi

HIST_IGNORE_SPACE=true

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm

# # nix
# . /home/bosco/.nix-profile/etc/profile.d/nix.sh

# stack (haskell)
export PATH="$PATH:$HOME/.local/bin"


# export AWS_DEFAULT_PROFILE=anatomy


export ERL_AFLAGS="-kernel shell_history enabled -kernel shell_history_file_bytes 1024000"

# # Add RVM to PATH for scripting. Make sure this is the last PATH variable change.
# export PATH="$PATH:$HOME/.rvm/bin"

# rebar3
export PATH=$PATH:/home/bosco/.cache/rebar3/bin

# fly.io
export PATH=$PATH:/home/bosco/.fly/bin

# npm global installs
export PATH=$PATH:`npm config get prefix`/bin

# export EDITOR=nvim
export EDITOR="$HOME/nvim/nvim-linux-x86_64--nightly--0_13/bin/nvim"

. "$HOME/.cargo/env"

# opencode
export PATH=/home/bosco/.opencode/bin:$PATH

# bun completions
[ -s "/home/bosco/.bun/_bun" ] && source "/home/bosco/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
