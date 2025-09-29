local themes_path              = require("gears.filesystem").get_themes_dir()

local xresources               = require("beautiful.xresources")
local dpi                      = xresources.apply_dpi

local theme                    = {}

theme.font                     = "Fira Code Nerd Font 10"
theme.tasklist_disable_icon    = true
theme.wibar_height             = 30

theme.bg_normal                = "#111c22" -- hsl(200 35% 10%)
theme.bg_focus                 = "#316781" -- hsl(200 45% 35%)
theme.bg_urgent                = "#814c31" -- hsl(20 45% 35%)
theme.bg_minimize              = "#454f54" -- hsl(200 10% 30%)
theme.bg_systray               = theme.bg_normal
theme.tasklist_bg_focus        = "#1c3b4a" -- hsl(200 45% 20%)

theme.fg_normal                = "#8f9ca3" -- hsl(200 10% 60%)
theme.fg_focus                 = "#abb5ba" -- hsl(200 10% 70%)
theme.fg_urgent                = theme.bg_focus
theme.fg_minimize              = theme.fg_normal
theme.taglist_fg_empty         = "#454f54" -- hsl(200 10% 30%)

theme.gap_single_client        = false
theme.useless_gap              = dpi(1)
theme.border_width             = dpi(2)
theme.border_normal            = "#73848c" -- hsl(200 10% 50%)
theme.border_focus             = "#b25e34" -- hsl(20 55% 45%)
theme.border_marked            = "#3488b2" -- hsl(200 55% 45%)

theme.bg_wallpaper             = "#454f54" -- hsl(200 10% 30%)

theme.hotkeys_font             = theme.font
theme.hotkeys_description_font = theme.font
theme.hotkeys_bg               = theme.bg_minimize
theme.hotkeys_modifiers_fg     = theme.border_focus

-- You can use your own layout icons like this:
theme.layout_fairh             = themes_path .. "default/layouts/fairhw.png"
theme.layout_fairv             = themes_path .. "default/layouts/fairvw.png"
theme.layout_floating          = themes_path .. "default/layouts/floatingw.png"
theme.layout_magnifier         = themes_path .. "default/layouts/magnifierw.png"
theme.layout_max               = themes_path .. "default/layouts/maxw.png"
theme.layout_fullscreen        = themes_path .. "default/layouts/fullscreenw.png"
theme.layout_tilebottom        = themes_path .. "default/layouts/tilebottomw.png"
theme.layout_tileleft          = themes_path .. "default/layouts/tileleftw.png"
theme.layout_tile              = themes_path .. "default/layouts/tilew.png"
theme.layout_tiletop           = themes_path .. "default/layouts/tiletopw.png"
theme.layout_spiral            = themes_path .. "default/layouts/spiralw.png"
theme.layout_dwindle           = themes_path .. "default/layouts/dwindlew.png"
theme.layout_cornernw          = themes_path .. "default/layouts/cornernww.png"
theme.layout_cornerne          = themes_path .. "default/layouts/cornernew.png"
theme.layout_cornersw          = themes_path .. "default/layouts/cornersww.png"
theme.layout_cornerse          = themes_path .. "default/layouts/cornersew.png"

return theme
