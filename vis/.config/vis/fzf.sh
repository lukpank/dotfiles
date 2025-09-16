#!/bin/sh

prompt=${FZF_PROMPT%> }
cmd=${prompt%+*}
hidden=${prompt#$cmd}

ripgrep='rg --column --line-number --color=always --smart-case'

if [ "$1" = list ]; then
	case "$FZF_HEADER_LABEL" in
	:?*)
		path=${FZF_HEADER_LABEL#?}
		;;
	*)
		path=
		;;
	esac
	case "$prompt" in
	files)
		exec fd --type f '' $path
		;;
	files+hidden)
		exec fd --type f -H '' $path
		;;
	search)
		exec $ripgrep "$FZF_QUERY" $path
		;;
	search+hidden)
		exec $ripgrep -. "$FZF_QUERY" $path
		;;
	git-files*)
		exec git ls-files $path
		;;
	git-search*)
		exec git grep --column --line-number --color=always "$FZF_QUERY" $path
		;;
	jj-files*)
		exec jj file list --ignore-working-copy $path
		;;
	jj-search*)
		exec $ripgrep "$FZF_QUERY" $(jj file list --ignore-working-copy $path)
		;;
	esac
	exit
fi

if [ "$1" = preview ]; then
	if [ -n "$3" ]; then
		start=$(( $3 - $FZF_PREVIEW_LINES / 2 ))
		if [ $start -lt 1 ]; then
			start=1
		fi
		end=$(( $start + $FZF_PREVIEW_LINES ))
		exec bat --style=numbers --color=always --highlight-line $3 --line-range $start:$end $2
	else
		exec bat --style=numbers --color=always $2
	fi
fi

reload="reload(sh $0 list || true)"
no_search="rebind(change)+disable-search"
search="unbind(change)+enable-search"

if [ "$1" = key ]; then
	case "$FZF_KEY" in
	alt-d)
		path=${FZF_HEADER_LABEL#?}
		case "$FZF_HEADER_LABEL" in
		.?*)
			echo "change-header(path: $path)+change-header-label(:$path)+$reload"
			;;
		*)
			echo "change-header()+change-header-label(.$path)+$reload"
			;;
		esac
		;;
	alt-f)
		case "$cmd" in
		*files)
			prompt="files$hidden"
			;;
		*search)
			prompt="${cmd%-*}-files$hidden"
			;;
		esac
		echo "change-prompt($prompt> )+$search+$reload"
		;;
	alt-g)
		case "$cmd" in
		*files)
			prompt="git-files$hidden"
			echo "change-prompt($prompt> )+$search+$reload"
			;;
		*search)
			prompt="git-search$hidden"
			echo "change-prompt($prompt> )+$no_search+$reload"
			;;
		esac
		;;
	alt-h)
		if [ -z "$hidden" ]; then
			prompt="$cmd+hidden"
		else
			prompt="$cmd"
		fi
		echo "change-prompt($prompt> )+$reload"
		;;
	alt-j)
		case "$cmd" in
		*files)
			prompt="jj-files$hidden"
			echo "change-prompt($prompt> )+$search+$reload"
			;;
		*search)
			prompt="jj-search$hidden"
			echo "change-prompt($prompt> )+$no_search+$reload"
			;;
		esac
		;;
	alt-s)
		case "$cmd" in
		*files)
			prompt="${cmd%-*}-search$hidden"
			;;
		*search)
			prompt="search$hidden"
			;;
		esac
		echo "change-prompt($prompt> )+$no_search+$reload"
		;;
	esac
	exit
fi

if [ -n "$2" ]; then
	label=".$2"
else
	label=".."
fi

case ${1%+hidden} in
auto-files)
	git=$(git rev-parse --show-toplevel 2> /dev/null)
	jj=$(jj root --ignore-working-copy 2> /dev/null)
	if [ -n "$jj" ] && [ "${git#$jj}" = "$git" -o "$git" = "$jj" ]; then
		cmd="jj-files$hidden"
	elif [ -n "$git" ] && [ "${jj#$git}" = "$jj" ]; then
		cmd="git-files$hidden"
	else
		cmd="files"
	fi
	action="$search"
	prompt="$cmd> "
	;;
auto-search)
	git=$(git rev-parse --show-toplevel 2> /dev/null)
	jj=$(jj root --ignore-working-copy 2> /dev/null)
	if [ -n "$jj" ] && [ "${git#$jj}" = "$git" -o "$git" = "$jj" ]; then
		cmd="jj-search$hidden"
	elif [ -n "$git" ] && [ "${jj#$git}" = "$jj" ]; then
		cmd="git-search$hidden"
	else
		cmd="search"
	fi
	action="$no_search"
	prompt="$cmd> "
	;;
files|git-files|jj-files)
	cmd="$1"
	action="$search"
	prompt="$1> "
	;;
search|git-search|jj-search)
	cmd="$1"
	action="$no_search"
	prompt="$1> "
	;;
*)
	cmd="files"
	action="$search"
	prompt="files> "
	;;
esac
key="transform(sh $0 key)"

HELP='Keys:

alt-? help
alt-d toggle alternative directory
alt-f switch to files (twice for plain files)
alt-g switch to git
alt-j switch to jj
alt-h toggle hidden
alt-p toggle preview (also to turn off help)
alt-s switch to search (twice for plain search)
alt-u toggle preview window position (right or up)
'

exec fzf --query "$3" \
	--prompt "$prompt" \
	--header-label "$label" \
	--ansi \
	--delimiter : \
	--ghost '    (Use alt-? for help)' \
	--bind "change:$reload" \
	--bind "start:$reload+$action" \
	--bind "alt-d:$key" \
	--bind "alt-f:$key" \
	--bind "alt-g:$key" \
	--bind "alt-j:$key" \
	--bind "alt-h:$key" \
	--bind "alt-s:$key" \
	--bind "alt-p:change-preview(sh $0 preview {1} {2})+toggle-preview" \
	--bind "alt-u:change-preview-window(up|right)" \
	--bind "alt-?:change-preview(echo '$HELP')+show-preview"
