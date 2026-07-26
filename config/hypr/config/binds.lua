-- Visit https://wiki.hypr.land/Configuring/Basics/Binds/ for more help


-----------------
-- System Keys --
-----------------

-- Main Key
local mainMod = "SUPER"

-- Close apps
local closeWindowBind = hl.bind("SUPER + C", hl.dsp.window.close())

-- Logout
hl.bind("SUPER + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

-- Workspaces
for i = 1, 10 do
    local key = i % 10
    -- Switch workspaces with mainMod + [0-9]
    hl.bind("SUPER + " .. key,             hl.dsp.focus({ workspace = i}))
    -- Move active window to a workspace with mainMod + SHIFT + [0-9]
    hl.bind("SUPER + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Scroll Existing Workspaces
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER  + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Windows Focus
hl.bind("SUPER + left",  hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up",    hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down",  hl.dsp.focus({ direction = "down" }))

-- Move Windows
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })

-- Resize Windows
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Float Windows
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))

-- Rotate Split Windows
hl.bind("SUPER + J", hl.dsp.layout("togglesplit"))

-- Brightness Control
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("swayosd-client --brightness +10"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("swayosd-client --brightness -10"),                  { locked = true, repeating = true })

-- Volume Control
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("swayosd-client --output-volume raise"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("swayosd-client --output-volume lower"),      { locked = true, repeating = true })

-- Mute Key (Not Tested)
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"),   { locked = true, repeating = true })

-- Wifi Key
hl.bind("XF86RFKILL", hl.dsp.exec_cmd("nmcli radio wifi | grep -q 'enabled' && nmcli radio wifi off || nmcli radio wifi on"))

-- PrtScr Key (Screenshot)
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m output --clipboard-only"))

-- Wlogout
hl.bind("XF86PowerOff", hl.dsp.exec_cmd("pkill wlogout || wlogout -l ~/.config/hypr/wlogout/layout -C ~/.config/hypr/wlogout/style.css -b 4 -c 0 -r 0"))


------------------
-- Applications --
------------------

local terminal    = "kitty"
local fileManager = "kitty -e yazi"
local menu        = "nwg-drawer -s ~/.config/hypr/nwg-drawer/drawer.css -ovl"

hl.bind("SUPER + Q", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + E", hl.dsp.exec_cmd(fileManager))
hl.bind("SUPER + space", hl.dsp.exec_cmd(menu))

hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock --config ~/.config/hypr/hyprlock/hyprlock.conf"))
hl.bind("SUPER + P", hl.dsp.exec_cmd("hyprpicker -a -frgb -o{0},{1},{2}"))
hl.bind("SUPER + Escape", hl.dsp.exec_cmd("swaync-client -t -sw"))


-------------
-- Testing --
-------------

 -- Waybar Refresh
 hl.bind("SUPER + R", hl.dsp.exec_cmd("killall waybar && waybar -c ~/.config/hypr/waybar/config.jsonc -s ~/.config/hypr/waybar/style.css"))
 
 -- SwayOSD Refresh
 --hl.bind("SUPER + S", hl.dsp.exec_cmd("pkill -x swayosd-server && swayosd-server --config=/home/user/.config/hypr/swayosd/config.toml --style=/home/user/.config/hypr/swayosd/style.css --top-margin=0.95 --duration=2500"))

 -- Notification Test
 hl.bind("SUPER + k", hl.dsp.exec_cmd("notify-send 'System Update' 'Everything looks pixel perfect!' --icon=utilities-terminal"))

 -- SwayNC Refresh
 hl.bind("SUPER + d", hl.dsp.exec_cmd("pkill swaync && swaync -c ~/.config/hypr/swaync/config.json -s ~/.config/hypr/swaync/style.css &"))
