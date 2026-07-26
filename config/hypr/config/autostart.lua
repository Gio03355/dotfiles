-- Visit https://wiki.hypr.land/Configuring/Basics/Autostart/ for more help


----------------------------
-- Autostart Applications --
----------------------------

hl.on("hyprland.start", function () 
  
  -- Launch Hyprpaper 
  hl.exec_cmd("hyprpaper -c ~/.config/hypr/hyprpaper/hyprpaper.conf")

  -- Launch Waybar
  hl.exec_cmd("waybar -c ~/.config/hypr/waybar/config.jsonc -s ~/.config/hypr/waybar/style.css")

  -- Run Bluez-daemon
  hl.exec_cmd("blueman-applet")
  
  -- Run Hypridle
  hl.exec_cmd("hypridle -c ~/.config/hypr/hypridle/hypridle.conf")

  -- Run Avizo
  hl.exec_cmd("avizo-service")

    -- Run SwayOSD
  hl.exec_cmd("swayosd-server --config=/home/user/.config/hypr/swayosd/config.toml --style=/home/user/.config/hypr/swayosd/style.css --top-margin=0.95")

  -- Run Swaync
  hl.exec_cmd("swaync -c ~/.config/hypr/swaync/config.json -s ~/.config/hypr/swaync/style.css")

  -- Apply Cursor Theme
  hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")
  
  -- Apply Cursor Theme to GTK/Gnome apps
  hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-ice'")
  
  hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size 24")
end)