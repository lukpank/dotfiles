alias v=nvim
alias k=kak
if [ "$TERM" = xterm-256color ]; then
    # hack for emacsclient in alacritty
    alias emw='TERM=st-256color emacsclient -r -a kak'
    alias emn='TERM=st-256color emacsclient -r -n -a kak'
    alias emt='TERM=st-256color emacsclient -nw -a kak'
    export EDITOR='TERM=st-256color emacsclient -nw -a kak'
    export VISUAL='TERM=st-256color emacsclient -nw -a kak'
else
    alias emw='emacsclient -r -a kak'
    alias emn='emacsclient -r -n -a kak'
    alias emt='emacsclient -r -nw -a kak'
fi
alias hs='history $HISTSIZE | rg'
alias kc='kak -c "$(kak -l | kff)"'
alias kf='fd -t f | kff | xargs kd'
alias kh='fd -H -t f | kff | xargs kd'
alias ll='ls -l --color=auto'
alias ls='ls --color=auto'
alias tl='tmux list-sessions'
alias rgh='rg -.'
alias fdh='fd -H'
alias lg=lazygit
alias z='cd $(fd -t d --one-file-system . ~ | kff)'

eval $(dircolors)

alias nocaps='setxkbmap pl -option ctrl:nocaps'
alias fixdp='xrandr --output DP-0 --right-of DP-2'
alias a4='COLORTERM=truecolor TERM=xterm-256color a4'

mon() {
    local mon=$(KFF_DEFAULT_COMMAND='xrandr | grep -i "^[a-z]"' kff | awk '{print $1}')
    local res=$(KFF_DEFAULT_COMMAND='echo "1920x1080\n2560x1440\n3840x2160"' kff)
    local where=$(KFF_DEFAULT_COMMAND='echo "left-of\nright-of\nbelow\nabove\nsame-as"' kff)
    local alt=$(KFF_DEFAULT_COMMAND='xrandr | grep -i "^[a-z]"' kff | awk '{print $1}')
    xrandr --output "$mon" --mode "$res" "--$where" "$alt" --auto
}

zzz() {
    sudo echo
    if [[ -n "$WAYLAND_DISPLAY" ]]; then
        swaylock &
    else
        slock &
    fi
    sleep 1
    sudo /usr/bin/zzz
}

a4i() {
	local Q="${@:-}"
	local NAME=$(a4 -l | grep '^ ' | fzy -q "$Q" | tr '\t' ' ' | cut -d' ' -f6-)
	if [ -n "$NAME" ]; then
		a4 -a "$NAME"
	fi
}

tn() {
	if [ $# -eq 0 ]; then
		tmux new
	else
		tmux new -A -s "$@"
	fi
}

tni() {
	local Q="${@:-}"
	local DIR=$(zoxide query -l | vis-menu -p 'Dir:' -l 10 "$Q")
	if [ -n "$DIR" ]; then
		local NAME=$(echo | vis-menu -p 'Session name:' $(basename $DIR))
		if [ -n "$DIR" ]; then
			tmux new -A -s "$NAME" -c "$DIR"
		fi
	fi
}

ta() {
	if [ $# -eq 0 ]; then
		tmux attach
	else
		tmux attach -t "$@"
	fi
}

tai() {
	local Q="${@:-}"
	local NAME=$(tmux ls | vis-menu -p 'Session:' -l 10 "$Q" | cut -d: -f1)
	if [ -n "$NAME" ]; then
		tmux attach -t "$NAME"
	fi
}

vf() {
	if [ "$TERM" = "xterm-kitty" ]; then
		local FILE=$(kitten choose-file)
		[ -n "$FILE" ] && nvim "$FILE"
	else
		nvim $(fzf --multi)
	fi
}

vd() {
	if [ "$TERM" = "xterm-kitty" ]; then
		local DIR=$(kitten choose-file --mode dir)
		[ -n "$DIR" ] && ( cd "$DIR" && exec nvim )
	else
		local DIR=$(fzf --walker dir,follow,hidden)
		[ -n "$DIR" ] && ( cd "$DIR" && exec nvim )
	fi
}

vz() {
	local DIR=$(zoxide query -l | fzf --query "$Q")
	[ -n "$DIR" ] && ( cd "$DIR" && exec nvim )
}
