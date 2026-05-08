# LP Dark

declare-option str bg "111c22"
declare-option str bgmenu "262b40"
declare-option str fg "a1a3aa"
declare-option str orange "d78c42"
declare-option str blue "42a5d7"
declare-option str sand "f2d1a6"
declare-option str mint "96e9bf"
declare-option str brick "b25e34"
declare-option str darkmint "53acac"
declare-option str pink "cc66cc"
declare-option str pink2 "be59c0"
declare-option str purple "7461d1"
declare-option str yellow "acac53"
declare-option str yellow2 "949438"
declare-option str comment "70675c"
declare-option str red "ae4242"
declare-option str gray "8f92a3"
declare-option str green "667c50"
declare-option str darkgreen "1c4a21"

declare-option str selectionalpha "80"

## CODE

set-face global value "rgb:%opt{mint}"
set-face global type "rgb:%opt{darkmint}"
set-face global variable "rgb:%opt{yellow}"
set-face global module "rgb:%opt{blue}"
set-face global function "rgb:%opt{yellow}"
set-face global string "rgb:%opt{brick}"
set-face global keyword "rgb:%opt{sand}"
set-face global operator "rgb:%opt{orange}"
set-face global attribute "rgb:%opt{yellow2}"
set-face global comment "rgb:%opt{comment}"
set-face global documentation "rgb:%opt{comment}"
set-face global meta "rgb:%opt{pink2}"
set-face global bultin "rgb:%opt{green}"

## MARKUP

set-face global title "rgb:%opt{brick}"
set-face global header "rgb:%opt{orange}"
set-face global mono "rgb:%opt{yellow2}"
set-face global block "rgb:%opt{darkmint}"
set-face global link "rgb:%opt{blue}"
set-face global bullet "rgb:%opt{orange}"
set-face global list "rgb:%opt{orange}"

## BUILTIN

set-face global Default "rgb:%opt{fg},rgb:%opt{bg}"
set-face global PrimarySelection "rgb:%opt{bg},rgba:%opt{mint}%opt{selectionalpha}"
set-face global SecondarySelection "rgb:%opt{bg},rgba:%opt{blue}%opt{selectionalpha}"
set-face global PrimaryCursor "rgb:%opt{bg},rgb:%opt{mint}"
set-face global SecondaryCursor "rgb:%opt{bg},rgb:%opt{blue}"
set-face global PrimaryCursorEol "rgb:%opt{bg},rgb:%opt{pink}"
set-face global SecondaryCursorEol "rgb:%opt{bg},rgb:%opt{purple}"
set-face global MenuForeground "rgb:%opt{fg},rgb:%opt{darkgreen}"
set-face global MenuBackground "rgb:%opt{fg},rgb:%opt{bgmenu}"
set-face global MenuInfo "rgb:%opt{comment}"
set-face global Information "rgb:%opt{fg},rgb:%opt{bgmenu}"
set-face global InlineInformation "rgb:%opt{brick}"
set-face global Error "rgb:%opt{orange}"
set-face global DiagnosticError "default,default,rgb:%opt{red}+c"
set-face global DiagnosticWarning "default,default,rgb:%opt{yellow}+c"
set-face global StatusLine "rgb:%opt{fg},rgb:%opt{bgmenu}"
set-face global StatusLineMode "rgb:%opt{mint}"
set-face global StatusLineInfo "rgb:%opt{sand}"
set-face global StatusLineValue "rgb:%opt{mint}"
set-face global StatusCursor "rgb:%opt{bg},rgb:%opt{mint}"
set-face global Prompt "rgb:%opt{mint}"
set-face global BufferPadding "rgb:%opt{bg},rgb:%opt{bg}"

# Built-in highlighter faces

set-face global LineNumbers "rgb:%opt{comment}"
set-face global LineNumberCursor "rgb:%opt{comment}"
set-face global LineNumbersWrapped "rgb:%opt{bg},rgb:%opt{bg}"
set-face global MatchingChar "rgb:%opt{sand}"
set-face global Whitespace "rgb:%opt{gray}"
set-face global WhitespaceIndent "rgb:%opt{gray}"
set-face global WrapMarker "rgb:%opt{sand}"

# PLUGINS

# kak-lsp

set-face global InfoDefault "default"
set-face global InfoBlock "rgb:%opt{darkmint}"
set-face global InfoBlockQuote "rgb:%opt{orange}"
set-face global InfoBullet "rgb:%opt{orange}"
set-face global InfoHeader "rgb:%opt{orange}"
set-face global InfoLink "rgb:%opt{blue}"
set-face global InfoLinkMono "rgb:%opt{yellow2}"

set-face global InfoMono "rgb:%opt{darkmint}"
set-face global InfoRule "rgb:%opt{orange}"
set-face global InfoDiagnosticError "rgb:%opt{red}"
set-face global InfoDiagnosticHint "rgb:%opt{blue}"
set-face global InfoDiagnosticInformation "rgb:%opt{sand}"
set-face global InfoDiagnosticWarning "rgb:%opt{yellow}"

set-face global LineFlagError "rgb:%opt{red}"
set-face global LineFlagHint "rgb:%opt{blue}"
set-face global LineFlagInfo "rgb:%opt{sand}"
set-face global LineFlagWarning "rgb:%opt{yellow}"

set-face global InlayDiagnosticError "rgb:%opt{red}"
set-face global InlayDiagnosticHint "rgb:%opt{blue}"
set-face global InlayDiagnosticInfo "rgb:%opt{sand}"
set-face global InlayDiagnosticWarning "rgb:%opt{yellow}"

set-face global LineFlagError "rgb:%opt{red}"
set-face global LineFlagHint "rgb:%opt{blue}"
set-face global LineFlagInfo "rgb:%opt{sand}"
set-face global LineFlagWarning "rgb:%opt{yellow}"
