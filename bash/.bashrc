# Omarchy environment (OMARCHY_PATH + PATH), needed even for non-interactive shells
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# If not running interactively, don't do anything else
[[ $- != *i* ]] && return

# default/bash/rc は読まない。Tab が menu-complete になる inputrc や
# alias・関数一式が付いてきて、素の bash の挙動が変わるのがうざいため。
# omarchy コマンドは上の env-bootstrap（PATH）だけで使える。

# ---- ここから自分の分（旧 .bashrc からの移植） ----
export PS1='\[\e[33m\]\u@\h:\[\e[32m\]\w\[\e[0m\]\$ '
export EDITOR='vim'
export LSCOLORS=Cxfxcxdxbxegedabagacad
alias ls='ls --color'
alias ll='ls -alF'
alias la='ls -A'
alias grep='grep --color=auto'
alias oc='sudo -i -u ocbot'
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
HISTFILESIZE=200000
