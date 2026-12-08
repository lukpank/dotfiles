# Install zap:
# % git clone https://github.com/zap-zsh/zap.git --branch=release-v1 ~/.local/share/zap

export FZF_DEFAULT_OPTS='--color=bg+:#808080'
zstyle ':fzf-tab:*' fzf-flags $FZF_DEFAULT_OPTS

[ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh" ] && source "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh"
plug "jeffreytse/zsh-vi-mode"

autoload -Uz compinit
compinit

plug "Aloxaf/fzf-tab"
plug "zap-zsh/fzf"
plug "zsh-users/zsh-autosuggestions"
plug "zsh-users/zsh-syntax-highlighting"
plug "MichaelAquilina/zsh-you-should-use"
plug "larkery/zsh-histdb"

if which zoxide > /dev/null; then
    eval "$(zoxide init zsh)"
else
    plug "agkozak/zsh-z"
    ZSHZ_ECHO=1
    setopt autocd
fi

ZSH_HIGHLIGHT_STYLES[comment]=fg=blue
HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND=bg=magenta,fg=black,bold
HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_NOT_FOUND=bg=red,fg=black,bold

# Prompt.

if which starship > /dev/null; then
    eval "$(starship init zsh)"
else
    autoload -Uz vcs_info
    precmd () { vcs_info }
    setopt prompt_subst
    zstyle ':vcs_info:git:*' check-for-changes true
    zstyle ':vcs_info:git:*' formats '%F{green}%r%f/%F{yellow}%S%f %F{magenta}(%b)%u%c%f '
    zstyle ':vcs_info:git:*' actionformats '%F{green}%r%f/%F{yellow}%S%f %F{magenta}(%b|%a)%u%c%f '
    zstyle ':vcs_info:*' nvcsformats '%F{green}%~%f%b '
    zstyle ':vcs_info:*' enable git
    PS1='%B%F{blue}%n@%m%f ${vcs_info_msg_0_}%B%#%f%b '
    RPROMPT='%(?..%B%F{red}%?%f%b)'
fi

# History.

HISTFILE=${ZDOTDIR:-~}/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt append_history
setopt extended_history
setopt hist_expire_dups_first
setopt hist_find_no_dups
setopt hist_ignore_all_dups
setopt hist_ignore_space
setopt hist_reduce_blanks
setopt inc_append_history
setopt share_history

autoload -Uz add-zsh-hook
source "${XDG_DATA_HOME:-$HOME/.local/share}/zap/plugins/zsh-histdb/histdb-fzf.zsh"
zvm_after_init_commands+=('bindkey "^r" _fzf_histdb_widget')
bindkey -M vicmd "^[r" _fzf_histdb_widget
bindkey -M viins "^[r" _fzf_histdb_widget

_zsh_autosuggest_strategy_histdb_top() {
    local query="
        select commands.argv from history
        left join commands on history.command_id = commands.rowid
        left join places on history.place_id = places.rowid
        where commands.argv LIKE '$(sql_escape $1)%'
        group by commands.argv, places.dir
        order by places.dir != '$(sql_escape $PWD)', count(*) desc
        limit 1
    "
    suggestion=$(_histdb_query "$query")
}

ZSH_AUTOSUGGEST_STRATEGY=histdb_top

# Convenience.

bindkey -M vicmd '^[h' run-help
bindkey -M viins '^[h' run-help

setopt glob_complete
setopt interactive_comments

# Aliases.

for f in ~/.config/shellconfig/*.sh(N) ~/.config/shellconfig/*.zsh(N); do source "$f"; done
