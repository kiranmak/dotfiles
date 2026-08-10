# Enable the subsequent settings only in interactive sessions
case $- in
  *i*) ;;
    *) return;;
esac

# exports bashconfig="mate ~/.bashrc"
export DOTF=~/Github/dotfiles
source ${DOTF}/LS_COLORS/lscolors.sh
export PATH="~/miniconda3/condabin/:/usr/local/sbin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

export LS_COLORS="$(vivid generate ayu)"
# append history
shopt -s histappend
export HISTSIZE=4096
export XDG_RUNTIME_DIR=/run/user/$(id -u)
export RUNLEVEL=3

source ${DOTF}/aliases
function vi
{

    export BACKGROUND=$(xtermcontrol --get-bg)
    if [ "$BACKGROUND" == "rgb:1e1e/1e1e/2e2e" ]; then
        env vim --cmd "let theme = 'light'" $@
        #env vim --cmd "let theme = 'dark'" $@
    else
        env vim --cmd "let theme = 'light'" $@
    fi
}
export CSCOPE_EDITOR=vim
eval "$(starship init bash)"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/kiran/miniconda3/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/kiran/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/home/kiran/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/home/kiran/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
export LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu/:${LD_LIBRARY_PATH}
# <<< conda initialize <<<
# GPU settings
# Change the value to your PCI device ID
export INTEL_GPU="8086:7D55"

export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"
export PATH=$PATH:/snap/bin
