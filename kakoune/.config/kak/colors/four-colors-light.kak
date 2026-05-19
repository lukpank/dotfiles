# Four colors light theme

evaluate-commands %sh{
    bg="rgb:faf8f5"
    bgmenu="rgb:f6ede0"
    fg="rgb:696257"
    gray="rgb:58666d"

    yellow1="rgb:dcb46e"
    yellow2="rgb:af8842"
    yellow3="rgb:845f10"

    green1="rgb:73d0b1"
    green2="rgb:44a386"
    green3="rgb:04785d"

    blue1="rgb:95bcfb"
    blue2="rgb:6b90cc"
    blue3="rgb:43669f"

    pink1="rgb:eca0c4"
    pink2="rgb:bd7598"
    pink3="rgb:904c6e"

    echo "
        ## CODE

        set-face global value $pink1
        set-face global type $green2
        set-face global variable $yellow3
        set-face global module $pink3
        set-face global function $blue2
        set-face global string $yellow2
        set-face global keyword $blue1
        set-face global operator $pink2
        set-face global attribute $green1
        set-face global comment $green3
        set-face global documentation $green3
        set-face global meta $blue3
        set-face global builtin $green2

        ## MARKUP

        set-face global title $pink3
        set-face global header $pink2
        set-face global mono $yellow2
        set-face global block $blue2
        set-face global link $blue1
        set-face global bullet $pink1
        set-face global list $pink1

        ## BUILTIN

        set-face global Default $fg,$bg
        set-face global PrimarySelection $bg,$green3
        set-face global SecondarySelection $bg,$blue3
        set-face global PrimaryCursor $bg,$green1
        set-face global SecondaryCursor $bg,$blue1
        set-face global PrimaryCursorEol $bg,$pink1
        set-face global SecondaryCursorEol $bg,$yellow1
        set-face global MenuForeground $green1,$green3
        set-face global MenuBackground $fg,$bgmenu
        set-face global MenuInfo $green2
        set-face global Information $fg,$bgmenu
        set-face global InlineInformation $blue2,$bgmenu
        set-face global Error $pink2
        set-face global DiagnosticError default,default,$pink2+c
        set-face global DiagnosticWarning default,default,$yellow2+c
        set-face global DiagnosticInfo default,default,$green2+c
        set-face global DiagnosticHint default,default,$blue2+c
        set-face global StatusLine $fg,$bgmenu
        set-face global StatusLineMode $green2
        set-face global StatusLineInfo $yellow2
        set-face global StatusLineValue $blue2
        set-face global StatusCursor $bg,$green1
        set-face global Prompt $green2
        set-face global BufferPadding $bg,$bg

        # Built-in highlighter faces

        set-face global LineNumbers $blue3
        set-face global LineNumberCursor $green2
        set-face global LineNumbersWrapped $bg,$bg
        set-face global MatchingChar $yellow1
        set-face global Whitespace $gray
        set-face global WhitespaceIndent $gray
        set-face global WrapMarker $yellow1

        # PLUGINS

        # kak-lsp

        set-face global InfoDefault default
        set-face global InfoBlock $green2
        set-face global InfoBlockQuote $yellow2
        set-face global InfoBullet $pink1
        set-face global InfoHeader $pink3
        set-face global InfoLink $blue1
        set-face global InfoLinkMono $blue2

        set-face global InfoMono $blue2
        set-face global InfoRule $yellow2
        set-face global InfoDiagnosticError $pink2
        set-face global InfoDiagnosticHint $blue2
        set-face global InfoDiagnosticInformation $green2
        set-face global InfoDiagnosticWarning $yellow2

        set-face global LineFlagError $pink2
        set-face global LineFlagHint $blue2
        set-face global LineFlagInfo $green2
        set-face global LineFlagWarning $yellow2

        set-face global InlayDiagnosticError $pink2
        set-face global InlayDiagnosticHint $blue2
        set-face global InlayDiagnosticInfo $green2
        set-face global InlayDiagnosticWarning $yellow2

        set-face global SnippetsNextPlaceholders $bg,$green2
        set-face global SnippetsOtherPlaceholders $bg,$yellow2
    "
}
