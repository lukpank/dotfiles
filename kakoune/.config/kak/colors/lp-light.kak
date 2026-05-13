# LP light

declare-option str bg "faf8f5"
declare-option str bgmenu "f6ede0"
declare-option str fg "696257"
declare-option str light_yellow "e0b771"
declare-option str comment "a59d91"
declare-option str gray "58666d"

declare-option str red "d48490"
declare-option str orange "d4896e"
declare-option str yellow "bf9752"
declare-option str yellow_green "96a85e"
declare-option str green "62b289"
declare-option str cyan "40b1b7"
declare-option str blue "54aad1"
declare-option str blue_violet "7a9fdd"
declare-option str violet "9d94d9"
declare-option str pink "ba8ac5"
declare-option str pink_red "ce84a7"

declare-option str selectionalpha "90"

## CODE

set-face global value "rgb:%opt{yellow_green}"
set-face global type "rgb:%opt{cyan}"
set-face global variable "rgb:%opt{blue_violet}"
set-face global module "rgb:%opt{red}"
set-face global function "rgb:%opt{blue}"
set-face global string "rgb:%opt{green}"
set-face global keyword "rgb:%opt{pink}"
set-face global operator "rgb:%opt{orange}"
set-face global attribute "rgb:%opt{blue_violet}"
set-face global comment "rgb:%opt{comment}"
set-face global documentation "rgb:%opt{comment}"
set-face global meta "rgb:%opt{violet}"
set-face global bultin "rgb:%opt{pink_red}"

## MARKUP

set-face global title "rgb:%opt{pink_red}"
set-face global header "rgb:%opt{orange}"
set-face global mono "rgb:%opt{yellow_green}"
set-face global block "rgb:%opt{cyan}"
set-face global link "rgb:%opt{blue}"
set-face global bullet "rgb:%opt{orange}"
set-face global list "rgb:%opt{orange}"

## BUILTIN

set-face global Default "rgb:%opt{fg},rgb:%opt{bg}"
set-face global PrimarySelection "rgb:%opt{bg},rgba:%opt{green}%opt{selectionalpha}"
set-face global SecondarySelection "rgb:%opt{bg},rgba:%opt{blue}%opt{selectionalpha}"
set-face global PrimaryCursor "rgb:%opt{bg},rgb:%opt{green}"
set-face global SecondaryCursor "rgb:%opt{bg},rgb:%opt{blue}"
set-face global PrimaryCursorEol "rgb:%opt{bg},rgb:%opt{pink_red}"
set-face global SecondaryCursorEol "rgb:%opt{bg},rgb:%opt{violet}"
set-face global MenuForeground "rgb:%opt{fg},rgb:%opt{light_yellow}"
set-face global MenuBackground "rgb:%opt{fg},rgb:%opt{bgmenu}"
set-face global MenuInfo "rgb:%opt{comment}"
set-face global Information "rgb:%opt{fg},rgb:%opt{bgmenu}"
set-face global InlineInformation "rgb:%opt{yellow}"
set-face global Error "rgb:%opt{orange}"
set-face global DiagnosticError "default,default,rgb:%opt{red}+c"
set-face global DiagnosticWarning "default,default,rgb:%opt{yellow}+c"
set-face global StatusLine "rgb:%opt{fg},rgb:%opt{bgmenu}"
set-face global StatusLineMode "rgb:%opt{green}"
set-face global StatusLineInfo "rgb:%opt{yellow}"
set-face global StatusLineValue "rgb:%opt{green}"
set-face global StatusCursor "rgb:%opt{bg},rgb:%opt{green}"
set-face global Prompt "rgb:%opt{comment}"
set-face global BufferPadding "rgb:%opt{bg},rgb:%opt{bg}"

# Built-in highlighter faces

set-face global LineNumbers "rgb:%opt{comment}"
set-face global LineNumberCursor "rgb:%opt{comment}"
set-face global LineNumbersWrapped "rgb:%opt{bg},rgb:%opt{bg}"
set-face global MatchingChar "rgb:%opt{yellow_green}"
set-face global Whitespace "rgb:%opt{gray}"
set-face global WhitespaceIndent "rgb:%opt{gray}"
set-face global WrapMarker "rgb:%opt{yellow_green}"

# PLUGINS

# kak-lsp

set-face global InfoDefault "default"
set-face global InfoBlock "rgb:%opt{cyan}"
set-face global InfoBlockQuote "rgb:%opt{orange}"
set-face global InfoBullet "rgb:%opt{orange}"
set-face global InfoHeader "rgb:%opt{orange}"
set-face global InfoLink "rgb:%opt{blue}"
set-face global InfoLinkMono "rgb:%opt{pink}"

set-face global InfoMono "rgb:%opt{cyan}"
set-face global InfoRule "rgb:%opt{orange}"
set-face global InfoDiagnosticError "rgb:%opt{red}"
set-face global InfoDiagnosticHint "rgb:%opt{blue}"
set-face global InfoDiagnosticInformation "rgb:%opt{yellow_green}"
set-face global InfoDiagnosticWarning "rgb:%opt{yellow}"

set-face global LineFlagError "rgb:%opt{red}"
set-face global LineFlagHint "rgb:%opt{blue}"
set-face global LineFlagInfo "rgb:%opt{yellow_green}"
set-face global LineFlagWarning "rgb:%opt{yellow}"

set-face global InlayDiagnosticError "rgb:%opt{red}"
set-face global InlayDiagnosticHint "rgb:%opt{blue}"
set-face global InlayDiagnosticInfo "rgb:%opt{yellow_green}"
set-face global InlayDiagnosticWarning "rgb:%opt{yellow}"

set-face global LineFlagError "rgb:%opt{red}"
set-face global LineFlagHint "rgb:%opt{blue}"
set-face global LineFlagInfo "rgb:%opt{yellow_green}"
set-face global LineFlagWarning "rgb:%opt{yellow}"
