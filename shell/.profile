# ~/.profile: executed by the command interpreter for login shells.
# This file is not read by bash(1), if ~/.bash_profile or ~/.bash_login
# exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.

# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
#umask 022

export LANG=pl_PL.UTF-8

export EDITOR='emacsclient -nw -a kak'
export VISUAL='emacsclient -nw -a kak'

export BAT_THEME='Catppuccin Frappe'
export XDG_RUNTIME_DIR="$HOME/local/run"
export KFF_DEFAULT_COMMAND='fd -t f'

# if running bash
if [ -n "$BASH_VERSION" ]; then
    # include .bashrc if it exists
    if [ -f "$HOME/.bashrc" ]; then
        . "$HOME/.bashrc"
    fi
fi

for dir in ~/.cargo/bin ~/go/bin ~/.local/bin ~/bin; do
    if [ -d "$dir" ]; then
        PATH="$dir:$PATH"
    fi
done

export PATH

if [ -d ~/.local/share/man ]; then
    export MANPATH="$HOME/.local/share/man:$MANPATH"
fi

export GOPATH=~/.cache/go
export GOBIN=~/.local/bin

export ENV=~/.ashrc

# start X or Hyprland at login
if [ -z "$DISPLAY" -a -z "$WAYLAND_DISPLAY" -a "$(tty)" = /dev/tty1 ]; then
    if which emacs && [ -e ~/.emacs.d/init.el ]; then
       emacs --daemon
    fi

    if which /usr/bin/sx > /dev/null; then
        exec /usr/bin/sx ~/.xinitrc
    elif which /usr/bin/startx > /dev/null; then
        exec /usr/bin/startx
    elif which niri > /dev/null; then
        exec niri
    elif which river argen > /dev/null; then
        export XKB_DEFAULT_LAYOUT=pl
        exec river -c 'argen'
    elif which river kwm stdout-clock > /dev/null; then
        export XKB_DEFAULT_LAYOUT=pl
        exec river -c 'stdout-clock | kwm'
    elif which river rill > /dev/null; then
        export XKB_DEFAULT_LAYOUT=pl
        exec river -c rill
    elif which Hyprland > /dev/null && [ -d ~/.config/hypr ]; then
        exec Hyprland
    elif which river > /dev/null && [ -d ~/.config/river ]; then
        exec river
    fi
fi
