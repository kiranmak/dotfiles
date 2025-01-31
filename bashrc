# Enable the subsequent settings only in interactive sessions
case $- in
  *i*) ;;
    *) return;;
esac

# exports bashconfig="mate ~/.bashrc"
export DOTF=~/Github/dotfiles
source ${DOTF}/LS_COLORS/lscolors.sh
#export PATH="~/miniconda3/condabin/:/usr/local/sbin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/venv/venv/bin:$PATH"
export PATH="$HOME/Github/wshark-bin/run:$PATH"

if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # wsl and ubuntu stuff
    export CLAB_WORKDIR=~/Github/clab

elif [[ "$OSTYPE" == "darwin"* ]]; then
  # for MAC
  PATH="/Users/kiran/Work/perl5/bin${PATH:+:${PATH}}"; export PATH;
  PERL5LIB="/Users/kiran/Work/perl5/lib/perl5${PERL5LIB:+:${PERL5LIB}}";
  export PERL5LIB;
  PERL_LOCAL_LIB_ROOT="/Users/kiran/Work/perl5${PERL_LOCAL_LIB_ROOT:+:${PERL_LOCAL_LIB_ROOT}}";
  export PERL_LOCAL_LIB_ROOT;
  PERL_MB_OPT="--install_base \"/Users/kiran/Work/perl5\""; export PERL_MB_OPT;
  PERL_MM_OPT="INSTALL_BASE=/Users/kiran/Work/perl5"; export PERL_MM_OPT;

  export PATH="/usr/local/opt/ruby/bin:$PATH"
  export PATH="/usr/local/lib/ruby/gems/3.1.0/bin:$PATH"
  eval "$(rbenv init -)"
  export PATH="/Library/TeX/texbin:$PATH"
fi

export OMP_NUM_THREADS=16

if [[ "$OSTYPE" == "linux-gnu"* ]]; then
  # tabtab source for serverless package
  # uninstall by removing these lines or running `tabtab uninstall serverless`
  [ -f /home/kiran/Github/lambda/serverless-nodejs-template/node_modules/tabtab/.completions/serverless.bash ] && . /home/kiran/Github/lambda/serverless-nodejs-template/node_modules/tabtab/.completions/serverless.bash
  # tabtab source for sls package
  # uninstall by removing these lines or running `tabtab uninstall sls`
  [ -f /home/kiran/Github/lambda/serverless-nodejs-template/node_modules/tabtab/.completions/sls.bash ] && . /home/kiran/Github/lambda/serverless-nodejs-template/node_modules/tabtab/.completions/sls.bash
  # tabtab source for slss package
  # uninstall by removing these lines or running `tabtab uninstall slss`
  [ -f /home/kiran/Github/lambda/serverless-nodejs-template/node_modules/tabtab/.completions/slss.bash ] && . /home/kiran/Github/lambda/serverless-nodejs-template/node_modules/tabtab/.completions/slss.bash

fi

export LS_COLORS="$(vivid generate ayu)"
# append history
shopt -s histappend
export HISTSIZE=4096
export XDG_RUNTIME_DIR=/run/user/$(id -u)
export RUNLEVEL=3

source ${DOTF}/aliases
eval "$(starship init bash)"

