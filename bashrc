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

# ======================================= COLORS ======================================= #
# Foreground and ANSI palette (normal and bright).
if [[ -t 1 ]]; then
    printf '\e]10;#e0e2ea\a'
    printf '\e]4;%d;#%s\a' \
         0 1e1e22   1 d99aab   2 a6d8a8   3 ebcb8b   4 89b4da   5 c4a7e7   6 89dceb   7 d8dee9 \
         8 9699a6   9 f38ba8  10 a6d8a8  11 f9d79c  12 89b4da  13 cba6f7  14 89dceb  15 e0e2ea
    bind 'set colored-stats on'
fi

# ======================================= PROMPT ======================================= #
# PS1='\W $ '
_prompt_git() {
    local branch dirty=''
    branch=$(git symbolic-ref --short HEAD 2>/dev/null) || return
    [[ -n $(git status --porcelain) ]] && dirty='*'
    printf ' (%s)%s' "$branch" "$dirty"
}

PS1='\[\e[1;38;2;217;154;171m\]\W\[\e[90m\]$(_prompt_git)\[\e[39m\] \$\[\e[0m\] '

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

# ================================ GNOME CONSOLE (KGX) ================================= #
# Remember the last working directory.
if [[ ${TERM_PROGRAM-} == kgx ]]; then
    _kgx_file="$HOME/.cache/kgx-last-dir"
    if [[ ${PROMPT_COMMAND[*]} != *_kgx_save* ]]; then
        if [[ $PWD == "$HOME" && -r $_kgx_file ]]; then
            IFS= read -r _kgx_dir < "$_kgx_file" && [[ -d $_kgx_dir ]] && cd -- "$_kgx_dir"
            unset _kgx_dir
        fi
        PROMPT_COMMAND+=(_kgx_save)
    fi

    _kgx_save() {
        local title=${PWD##*/}
        [[ $PWD == "$HOME" ]] && title='~'
        title=${title//[[:cntrl:]]/}
        printf '\033]0;%s\033\\' "${title:-/}"
        printf '%s\n' "$PWD" > "$_kgx_file"
        printf '\033]7;file://%s%s\033\\' "$HOSTNAME" "$(/usr/libexec/vte-urlencode-cwd)"
    }
fi
