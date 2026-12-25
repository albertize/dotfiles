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
case ${TERM-} in
    xterm-color|*-256color) PS1='\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]\$ ' ;;
esac

# ====================================== ALIASES ======================================= #
alias ls='ls --color=auto'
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

# ================================ GNOME CONSOLE (KGX) ================================= #
# Remember the last working directory.
if [[ ${TERM_PROGRAM-} == kgx && ${PROMPT_COMMAND[*]} != *_kgx_save* ]]; then
    _kgx_file="$HOME/.cache/kgx-last-dir"
    if [[ $PWD == "$HOME" && -r $_kgx_file ]]; then
        IFS= read -r _kgx_dir < "$_kgx_file" && [[ -d $_kgx_dir ]] && cd -- "$_kgx_dir"
        unset _kgx_dir
    fi

    _kgx_save() {
        printf '%s\n' "$PWD" > "$_kgx_file"
        printf '\033]7;file://%s%s\033\\' "$HOSTNAME" "$(/usr/libexec/vte-urlencode-cwd)"
    }
    PROMPT_COMMAND+=(_kgx_save)
fi
