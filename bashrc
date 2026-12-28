# ================================= INTERACTIVE SHELL ================================== #
[[ $- == *i* ]] || return

# ====================================== HISTORY ======================================= #
HISTCONTROL=ignoreboth
HISTSIZE=1000
HISTFILESIZE=2000
shopt -s histappend

# ======================================== PATH ======================================== #
# Add missing paths for shells that don't inherit PATH from ~/.profile.
if ! shopt -q login_shell; then
    [[ :$PATH: == *":$HOME/.cargo/bin:"* ]] || PATH="$HOME/.cargo/bin:$PATH"
    [[ :$PATH: == *":$HOME/.local/bin:"* ]] || PATH="$HOME/.local/bin:$PATH"
fi

# ======================================= PROMPT ======================================= #
PS1='\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]\$ '

# ====================================== ALIASES ======================================= #
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias v='nvim'
alias r='source ~/.bashrc'

# ================================== BASH COMPLETION =================================== #
if [[ -r /etc/profile.d/bash_completion.sh ]]; then
    . /etc/profile.d/bash_completion.sh
fi

# ==================================== BASH CUSTOM ===================================== #
if [[ -r ~/.bash_custom ]]; then
    . ~/.bash_custom
fi
