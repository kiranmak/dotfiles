# Enable the subsequent settings only in interactive sessions
case $- in
  *i*) ;;
    *) return;;
esac

# Path to your oh-my-bash installation.
export OSH=~/Github/dotfiles/.oh-my-bash
DOTF=~/Github/dotfiles

#OSH_THEME="doubletime_multiline"
OSH_THEME="envy"
#OSH_THEME="nwinkler_random_colors"

OMB_USE_SUDO=true

source "$OSH"/oh-my-bash.sh

PATH="/Users/kiran/Work/perl5/bin${PATH:+:${PATH}}"; export PATH;
PERL5LIB="/Users/kiran/Work/perl5/lib/perl5${PERL5LIB:+:${PERL5LIB}}";
export PERL5LIB;
PERL_LOCAL_LIB_ROOT="/Users/kiran/Work/perl5${PERL_LOCAL_LIB_ROOT:+:${PERL_LOCAL_LIB_ROOT}}";
export PERL_LOCAL_LIB_ROOT;
PERL_MB_OPT="--install_base \"/Users/kiran/Work/perl5\"";
export PERL_MB_OPT;
PERL_MM_OPT="INSTALL_BASE=/Users/kiran/Work/perl5";
export PERL_MM_OPT;

export PATH="/usr/local/opt/ruby/bin:$PATH"
export PATH="/usr/local/lib/ruby/gems/3.1.0/bin:$PATH"
eval "$(rbenv init -)"
export PATH="/usr/local/sbin:/Library/TeX/texbin:$PATH"
export GEM_HOME="$HOME/.gem"
export PATH="$GEM_HOME/:$GEM_HOME/bin:$PATH"
export PATH="/opt/homebrew/bin:$PATH"
source ${DOTF}/LS_COLORS/lscolors.sh
export LS_OPTIONS='--color=auto'
export CLICOLOR=YES

alias ls='ls $LS_OPTIONS'
alias ll='ls $LS_OPTIONS -l'
alias l='ls $LS_OPTIONS -lA'
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8
source ~/.fonts/*.sh
export OPENSSL_ROOT_DIR="/opt/homebrew/opt/openssl@3"
