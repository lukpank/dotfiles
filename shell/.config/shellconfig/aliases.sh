alias v=nvim
alias ll='ls -l'
alias ta='tmux attach -t'
alias tl='tmux list-sessions'
alias tn='tmux new -s'
alias fv='fzf --preview="bat --color=always --theme=Nord {}" --bind="enter:become(nvim {})"'
alias rgh='rg -.'
alias fdh='fd -H'

if which exa > /dev/null; then
    alias ls='exa --icons'
    alias tree='exa --tree --icons'
fi

alias nocaps='setxkbmap pl -option ctrl:nocaps'
alias fixdp='xrandr --output DP-0 --right-of DP-2'

vf() {
	if [ -z "$1" ]; then
		vis $(fzf)
	else
		vis $(fzf -q $1)
	fi
}
