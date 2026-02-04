#!/bin/bash
################################################################################
# Module 07: Dotfiles Configuration
# - Modern minimal Sway config
# - Waybar with Gruvbox and Nord themes
# - Alacritty terminal config
# - Wofi launcher styling
# - Dunst notifications
################################################################################

set -e

echo "Applying dotfiles and configurations..."

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$(dirname "$SCRIPT_DIR")/configs"

# Create config directories
mkdir -p ~/.config/{sway,waybar,alacritty,wofi,dunst}
mkdir -p ~/Pictures/wallpapers

# Install Sway configuration
echo "Installing Sway configuration..."
cat << 'EOF' > ~/.config/sway/config
# Sway Configuration
# Minimal & Modern

### Variables
set $mod Mod4
set $left h
set $down j
set $up k
set $right l
set $term alacritty
set $menu wofi --show drun

### Output configuration
output * bg #1d2021 solid_color

### Idle configuration
exec swayidle -w \
    timeout 300 'swaylock -f -c 000000' \
    timeout 600 'swaymsg "output * power off"' \
    resume 'swaymsg "output * power on"' \
    before-sleep 'swaylock -f -c 000000'

### Input configuration
input type:keyboard {
    xkb_layout us
    repeat_delay 300
    repeat_rate 50
}

input type:touchpad {
    dwt enabled
    tap enabled
    natural_scroll enabled
    middle_emulation enabled
}

### Autostart
exec autotiling
exec /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1
exec dunst
exec nm-applet --indicator
exec blueman-applet

### Key bindings - Core
bindsym $mod+Return exec $term
bindsym $mod+d exec $menu
bindsym $mod+q kill
bindsym $mod+Shift+c reload
bindsym $mod+Shift+e exec swaynag -t warning -m 'Exit sway?' -B 'Yes' 'swaymsg exit'

# Floating modifier
floating_modifier $mod normal

### Movement - Vim keys
bindsym $mod+$left focus left
bindsym $mod+$down focus down
bindsym $mod+$up focus up
bindsym $mod+$right focus right

bindsym $mod+Shift+$left move left
bindsym $mod+Shift+$down move down
bindsym $mod+Shift+$up move up
bindsym $mod+Shift+$right move right

### Movement - Arrow keys
bindsym $mod+Left focus left
bindsym $mod+Down focus down
bindsym $mod+Up focus up
bindsym $mod+Right focus right

bindsym $mod+Shift+Left move left
bindsym $mod+Shift+Down move down
bindsym $mod+Shift+Up move up
bindsym $mod+Shift+Right move right

### Workspaces
bindsym $mod+1 workspace number 1
bindsym $mod+2 workspace number 2
bindsym $mod+3 workspace number 3
bindsym $mod+4 workspace number 4
bindsym $mod+5 workspace number 5
bindsym $mod+6 workspace number 6
bindsym $mod+7 workspace number 7
bindsym $mod+8 workspace number 8
bindsym $mod+9 workspace number 9
bindsym $mod+0 workspace number 10

bindsym $mod+Shift+1 move container to workspace number 1
bindsym $mod+Shift+2 move container to workspace number 2
bindsym $mod+Shift+3 move container to workspace number 3
bindsym $mod+Shift+4 move container to workspace number 4
bindsym $mod+Shift+5 move container to workspace number 5
bindsym $mod+Shift+6 move container to workspace number 6
bindsym $mod+Shift+7 move container to workspace number 7
bindsym $mod+Shift+8 move container to workspace number 8
bindsym $mod+Shift+9 move container to workspace number 9
bindsym $mod+Shift+0 move container to workspace number 10

### Layout
bindsym $mod+b splith
bindsym $mod+v splitv
bindsym $mod+s layout stacking
bindsym $mod+w layout tabbed
bindsym $mod+e layout toggle split
bindsym $mod+f fullscreen
bindsym $mod+Shift+space floating toggle
bindsym $mod+space focus mode_toggle
bindsym $mod+a focus parent

### Scratchpad
bindsym $mod+Shift+minus move scratchpad
bindsym $mod+minus scratchpad show

### Resize mode
mode "resize" {
    bindsym $left resize shrink width 10px
    bindsym $down resize grow height 10px
    bindsym $up resize shrink height 10px
    bindsym $right resize grow width 10px
    
    bindsym Left resize shrink width 10px
    bindsym Down resize grow height 10px
    bindsym Up resize shrink height 10px
    bindsym Right resize grow width 10px
    
    bindsym Return mode "default"
    bindsym Escape mode "default"
}
bindsym $mod+r mode "resize"

### Screenshots
bindsym Print exec grim -g "$(slurp)" - | wl-copy
bindsym Shift+Print exec grim -g "$(slurp)" ~/Pictures/screenshots/$(date +%Y%m%d-%H%M%S).png
bindsym $mod+Print exec grim ~/Pictures/screenshots/$(date +%Y%m%d-%H%M%S).png

### Brightness
bindsym XF86MonBrightnessUp exec brightnessctl set +5%
bindsym XF86MonBrightnessDown exec brightnessctl set 5%-

### Volume
bindsym XF86AudioRaiseVolume exec pamixer -i 5
bindsym XF86AudioLowerVolume exec pamixer -d 5
bindsym XF86AudioMute exec pamixer -t
bindsym XF86AudioMicMute exec pamixer --default-source -t

### Media
bindsym XF86AudioPlay exec playerctl play-pause
bindsym XF86AudioNext exec playerctl next
bindsym XF86AudioPrev exec playerctl previous

### Lock screen
bindsym $mod+l exec swaylock -f -c 000000

### Application shortcuts
bindsym $mod+Shift+b exec brave-browser
bindsym $mod+Shift+f exec thunar

### Status bar
bar {
    swaybar_command waybar
}

### Appearance
gaps inner 8
gaps outer 4
default_border pixel 2
default_floating_border pixel 2
smart_borders on
smart_gaps on

# Font
font pango:FiraCode Nerd Font 10

# Load theme (gruvbox by default, switch with ~/.config/sway/switch-theme.sh)
include ~/.config/sway/theme

### Window rules
for_window [app_id="pavucontrol"] floating enable
for_window [app_id="blueman-manager"] floating enable
for_window [window_role="pop-up"] floating enable
for_window [window_role="dialog"] floating enable
for_window [window_type="dialog"] floating enable
for_window [app_id="thunar" title="File Operation Progress"] floating enable

# Application assignments
assign [app_id="brave-browser"] workspace number 1
assign [class="Steam"] workspace number 9
EOF

# Create theme switcher script
cat << 'EOF' > ~/.config/sway/switch-theme.sh
#!/bin/bash
THEME=${1:-gruvbox}

if [ "$THEME" = "gruvbox" ]; then
    ln -sf ~/.config/sway/theme-gruvbox ~/.config/sway/theme
    ln -sf ~/.config/waybar/config-gruvbox ~/.config/waybar/config
    ln -sf ~/.config/waybar/style-gruvbox.css ~/.config/waybar/style.css
    ln -sf ~/.config/alacritty/alacritty-gruvbox.toml ~/.config/alacritty/alacritty.toml
    ln -sf ~/.config/wofi/style-gruvbox.css ~/.config/wofi/style.css
    ln -sf ~/.config/dunst/dunstrc-gruvbox ~/.config/dunst/dunstrc
elif [ "$THEME" = "nord" ]; then
    ln -sf ~/.config/sway/theme-nord ~/.config/sway/theme
    ln -sf ~/.config/waybar/config-nord ~/.config/waybar/config
    ln -sf ~/.config/waybar/style-nord.css ~/.config/waybar/style.css
    ln -sf ~/.config/alacritty/alacritty-nord.toml ~/.config/alacritty/alacritty.toml
    ln -sf ~/.config/wofi/style-nord.css ~/.config/wofi/style.css
    ln -sf ~/.config/dunst/dunstrc-nord ~/.config/dunst/dunstrc
else
    echo "Unknown theme: $THEME"
    echo "Available: gruvbox, nord"
    exit 1
fi

swaymsg reload
killall waybar
waybar &
killall dunst
dunst &

echo "Theme switched to: $THEME"
EOF
chmod +x ~/.config/sway/switch-theme.sh

# Gruvbox theme for Sway
cat << 'EOF' > ~/.config/sway/theme-gruvbox
# Gruvbox Dark theme
set $bg     #1d2021
set $fg     #ebdbb2
set $red    #cc241d
set $green  #98971a
set $yellow #d79921
set $blue   #458588
set $purple #b16286
set $aqua   #689d6a
set $gray   #928374
set $orange #d65d0e

# Window colors         border  backgr  text    indicator child_border
client.focused          $blue   $blue   $bg     $blue     $blue
client.focused_inactive $gray   $gray   $fg     $gray     $gray
client.unfocused        $bg     $bg     $gray   $bg       $bg
client.urgent           $red    $red    $fg     $red      $red
EOF

# Nord theme for Sway
cat << 'EOF' > ~/.config/sway/theme-nord
# Nord theme
set $bg     #2e3440
set $fg     #d8dee9
set $polar1 #3b4252
set $polar2 #434c5e
set $polar3 #4c566a
set $frost1 #8fbcbb
set $frost2 #88c0d0
set $frost3 #81a1c1
set $frost4 #5e81ac
set $red    #bf616a
set $orange #d08770
set $yellow #ebcb8b
set $green  #a3be8c
set $purple #b48ead

# Window colors         border  backgr  text    indicator child_border
client.focused          $frost4 $frost4 $bg     $frost4   $frost4
client.focused_inactive $polar3 $polar3 $fg     $polar3   $polar3
client.unfocused        $bg     $bg     $polar3 $bg       $bg
client.urgent           $red    $red    $fg     $red      $red
EOF

# Install Waybar Gruvbox config
echo "Installing Waybar Gruvbox configuration..."
cat << 'EOF' > ~/.config/waybar/config-gruvbox
{
    "layer": "top",
    "position": "top",
    "height": 32,
    "spacing": 8,
    
    "modules-left": ["sway/workspaces", "sway/mode", "sway/window"],
    "modules-center": ["clock"],
    "modules-right": ["pulseaudio", "network", "cpu", "memory", "temperature", "battery", "tray"],
    
    "sway/workspaces": {
        "disable-scroll": true,
        "all-outputs": true,
        "format": "{name}",
        "persistent_workspaces": {
            "1": [],
            "2": [],
            "3": [],
            "4": [],
            "5": []
        }
    },
    
    "sway/mode": {
        "format": "<span style=\"italic\">{}</span>"
    },
    
    "sway/window": {
        "max-length": 50,
        "rewrite": {
            "(.*) — Mozilla Firefox": "🌎 $1",
            "(.*) - Brave": "🦁 $1"
        }
    },
    
    "clock": {
        "timezone": "Europe/Berlin",
        "tooltip-format": "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>",
        "format": "{:%H:%M   %a %d %b}"
    },
    
    "cpu": {
        "format": " {usage}%",
        "tooltip": true,
        "interval": 2
    },
    
    "memory": {
        "format": " {}%",
        "tooltip-format": "{used:0.1f}G / {total:0.1f}G used"
    },
    
    "temperature": {
        "thermal-zone": 2,
        "critical-threshold": 80,
        "format": "{icon} {temperatureC}°C",
        "format-icons": ["", "", ""]
    },
    
    "battery": {
        "states": {
            "warning": 30,
            "critical": 15
        },
        "format": "{icon} {capacity}%",
        "format-charging": " {capacity}%",
        "format-plugged": " {capacity}%",
        "format-icons": ["", "", "", "", ""],
        "tooltip-format": "{timeTo}, {capacity}%"
    },
    
    "network": {
        "format-wifi": " {essid}",
        "format-ethernet": " {ipaddr}",
        "format-disconnected": "⚠ Disconnected",
        "tooltip-format": "{ifname}: {ipaddr}/{cidr}\n{signalStrength}%"
    },
    
    "pulseaudio": {
        "format": "{icon} {volume}%",
        "format-muted": " Muted",
        "format-icons": {
            "headphone": "",
            "default": ["", "", ""]
        },
        "on-click": "pavucontrol",
        "tooltip-format": "{desc}"
    },
    
    "tray": {
        "spacing": 10
    }
}
EOF

cat << 'EOF' > ~/.config/waybar/style-gruvbox.css
* {
    font-family: "FiraCode Nerd Font", monospace;
    font-size: 13px;
    min-height: 0;
}

window#waybar {
    background: #1d2021;
    color: #ebdbb2;
}

#workspaces button {
    padding: 0 8px;
    background: transparent;
    color: #928374;
    border-bottom: 3px solid transparent;
}

#workspaces button.focused {
    background: #3c3836;
    color: #ebdbb2;
    border-bottom: 3px solid #458588;
}

#workspaces button:hover {
    background: rgba(60, 56, 54, 0.5);
}

#mode {
    background: #d79921;
    color: #1d2021;
    padding: 0 10px;
    margin: 0 5px;
}

#clock,
#battery,
#cpu,
#memory,
#temperature,
#network,
#pulseaudio,
#tray,
#window {
    padding: 0 10px;
}

#battery.charging {
    color: #98971a;
}

#battery.warning:not(.charging) {
    color: #d79921;
}

#battery.critical:not(.charging) {
    color: #cc241d;
}

#temperature.critical {
    color: #cc241d;
}

#window {
    color: #928374;
}

tooltip {
    background: #282828;
    border: 1px solid #928374;
    color: #ebdbb2;
}
EOF

# Install Waybar Nord config
echo "Installing Waybar Nord configuration..."
cat << 'EOF' > ~/.config/waybar/config-nord
{
    "layer": "top",
    "position": "top",
    "height": 32,
    "spacing": 8,
    
    "modules-left": ["sway/workspaces", "sway/mode", "sway/window"],
    "modules-center": ["clock"],
    "modules-right": ["pulseaudio", "network", "cpu", "memory", "temperature", "battery", "tray"],
    
    "sway/workspaces": {
        "disable-scroll": true,
        "all-outputs": true,
        "format": "{name}",
        "persistent_workspaces": {
            "1": [],
            "2": [],
            "3": [],
            "4": [],
            "5": []
        }
    },
    
    "sway/mode": {
        "format": "<span style=\"italic\">{}</span>"
    },
    
    "sway/window": {
        "max-length": 50,
        "rewrite": {
            "(.*) — Mozilla Firefox": "🌎 $1",
            "(.*) - Brave": "🦁 $1"
        }
    },
    
    "clock": {
        "timezone": "Europe/Berlin",
        "tooltip-format": "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>",
        "format": "{:%H:%M   %a %d %b}"
    },
    
    "cpu": {
        "format": " {usage}%",
        "tooltip": true,
        "interval": 2
    },
    
    "memory": {
        "format": " {}%",
        "tooltip-format": "{used:0.1f}G / {total:0.1f}G used"
    },
    
    "temperature": {
        "thermal-zone": 2,
        "critical-threshold": 80,
        "format": "{icon} {temperatureC}°C",
        "format-icons": ["", "", ""]
    },
    
    "battery": {
        "states": {
            "warning": 30,
            "critical": 15
        },
        "format": "{icon} {capacity}%",
        "format-charging": " {capacity}%",
        "format-plugged": " {capacity}%",
        "format-icons": ["", "", "", "", ""],
        "tooltip-format": "{timeTo}, {capacity}%"
    },
    
    "network": {
        "format-wifi": " {essid}",
        "format-ethernet": " {ipaddr}",
        "format-disconnected": "⚠ Disconnected",
        "tooltip-format": "{ifname}: {ipaddr}/{cidr}\n{signalStrength}%"
    },
    
    "pulseaudio": {
        "format": "{icon} {volume}%",
        "format-muted": " Muted",
        "format-icons": {
            "headphone": "",
            "default": ["", "", ""]
        },
        "on-click": "pavucontrol",
        "tooltip-format": "{desc}"
    },
    
    "tray": {
        "spacing": 10
    }
}
EOF

cat << 'EOF' > ~/.config/waybar/style-nord.css
* {
    font-family: "FiraCode Nerd Font", monospace;
    font-size: 13px;
    min-height: 0;
}

window#waybar {
    background: #2e3440;
    color: #d8dee9;
}

#workspaces button {
    padding: 0 8px;
    background: transparent;
    color: #4c566a;
    border-bottom: 3px solid transparent;
}

#workspaces button.focused {
    background: #3b4252;
    color: #d8dee9;
    border-bottom: 3px solid #5e81ac;
}

#workspaces button:hover {
    background: rgba(59, 66, 82, 0.5);
}

#mode {
    background: #ebcb8b;
    color: #2e3440;
    padding: 0 10px;
    margin: 0 5px;
}

#clock,
#battery,
#cpu,
#memory,
#temperature,
#network,
#pulseaudio,
#tray,
#window {
    padding: 0 10px;
}

#battery.charging {
    color: #a3be8c;
}

#battery.warning:not(.charging) {
    color: #ebcb8b;
}

#battery.critical:not(.charging) {
    color: #bf616a;
}

#temperature.critical {
    color: #bf616a;
}

#window {
    color: #4c566a;
}

tooltip {
    background: #3b4252;
    border: 1px solid #4c566a;
    color: #d8dee9;
}
EOF

# Install Alacritty Gruvbox config
echo "Installing Alacritty Gruvbox configuration..."
cat << 'EOF' > ~/.config/alacritty/alacritty-gruvbox.toml
[window]
padding = { x = 10, y = 10 }
decorations = "full"
opacity = 0.95

[font]
normal = { family = "FiraCode Nerd Font", style = "Regular" }
bold = { family = "FiraCode Nerd Font", style = "Bold" }
italic = { family = "FiraCode Nerd Font", style = "Italic" }
bold_italic = { family = "FiraCode Nerd Font", style = "Bold Italic" }
size = 11.0

[colors.primary]
background = "#1d2021"
foreground = "#ebdbb2"

[colors.normal]
black   = "#1d2021"
red     = "#cc241d"
green   = "#98971a"
yellow  = "#d79921"
blue    = "#458588"
magenta = "#b16286"
cyan    = "#689d6a"
white   = "#a89984"

[colors.bright]
black   = "#928374"
red     = "#fb4934"
green   = "#b8bb26"
yellow  = "#fabd2f"
blue    = "#83a598"
magenta = "#d3869b"
cyan    = "#8ec07c"
white   = "#ebdbb2"

[cursor]
style = { shape = "Block", blinking = "On" }

[scrolling]
history = 10000

[mouse]
hide_when_typing = true
EOF

# Install Alacritty Nord config
echo "Installing Alacritty Nord configuration..."
cat << 'EOF' > ~/.config/alacritty/alacritty-nord.toml
[window]
padding = { x = 10, y = 10 }
decorations = "full"
opacity = 0.95

[font]
normal = { family = "FiraCode Nerd Font", style = "Regular" }
bold = { family = "FiraCode Nerd Font", style = "Bold" }
italic = { family = "FiraCode Nerd Font", style = "Italic" }
bold_italic = { family = "FiraCode Nerd Font", style = "Bold Italic" }
size = 11.0

[colors.primary]
background = "#2e3440"
foreground = "#d8dee9"
dim_foreground = "#a5abb6"

[colors.cursor]
text   = "#2e3440"
cursor = "#d8dee9"

[colors.normal]
black   = "#3b4252"
red     = "#bf616a"
green   = "#a3be8c"
yellow  = "#ebcb8b"
blue    = "#81a1c1"
magenta = "#b48ead"
cyan    = "#88c0d0"
white   = "#e5e9f0"

[colors.bright]
black   = "#4c566a"
red     = "#bf616a"
green   = "#a3be8c"
yellow  = "#ebcb8b"
blue    = "#81a1c1"
magenta = "#b48ead"
cyan    = "#8fbcbb"
white   = "#eceff4"

[cursor]
style = { shape = "Block", blinking = "On" }

[scrolling]
history = 10000

[mouse]
hide_when_typing = true
EOF

# Install Wofi Gruvbox styling
echo "Installing Wofi Gruvbox styling..."
cat << 'EOF' > ~/.config/wofi/style-gruvbox.css
window {
    margin: 0px;
    border: 2px solid #458588;
    background-color: #1d2021;
    border-radius: 8px;
}

#input {
    margin: 5px;
    border: none;
    color: #ebdbb2;
    background-color: #3c3836;
    border-radius: 4px;
    padding: 8px;
}

#inner-box {
    margin: 5px;
    border: none;
    background-color: #1d2021;
}

#outer-box {
    margin: 5px;
    border: none;
    background-color: #1d2021;
}

#scroll {
    margin: 0px;
    border: none;
}

#text {
    margin: 5px;
    border: none;
    color: #ebdbb2;
} 

#entry:selected {
    background-color: #3c3836;
    border-radius: 4px;
}

#entry:selected #text {
    color: #458588;
}
EOF

# Install Wofi Nord styling
echo "Installing Wofi Nord styling..."
cat << 'EOF' > ~/.config/wofi/style-nord.css
window {
    margin: 0px;
    border: 2px solid #5e81ac;
    background-color: #2e3440;
    border-radius: 8px;
}

#input {
    margin: 5px;
    border: none;
    color: #d8dee9;
    background-color: #3b4252;
    border-radius: 4px;
    padding: 8px;
}

#inner-box {
    margin: 5px;
    border: none;
    background-color: #2e3440;
}

#outer-box {
    margin: 5px;
    border: none;
    background-color: #2e3440;
}

#scroll {
    margin: 0px;
    border: none;
}

#text {
    margin: 5px;
    border: none;
    color: #d8dee9;
} 

#entry:selected {
    background-color: #3b4252;
    border-radius: 4px;
}

#entry:selected #text {
    color: #5e81ac;
}
EOF

# Install Dunst Gruvbox config
echo "Installing Dunst Gruvbox configuration..."
cat << 'EOF' > ~/.config/dunst/dunstrc-gruvbox
[global]
    monitor = 0
    follow = mouse
    geometry = "300x5-10+40"
    progress_bar = true
    progress_bar_height = 10
    progress_bar_frame_width = 1
    progress_bar_min_width = 150
    progress_bar_max_width = 300
    indicate_hidden = yes
    shrink = no
    transparency = 10
    notification_height = 0
    separator_height = 2
    padding = 8
    horizontal_padding = 8
    frame_width = 2
    frame_color = "#458588"
    separator_color = frame
    sort = yes
    idle_threshold = 120
    font = FiraCode Nerd Font 10
    line_height = 0
    markup = full
    format = "<b>%s</b>\n%b"
    alignment = left
    vertical_alignment = center
    show_age_threshold = 60
    word_wrap = yes
    ignore_newline = no
    stack_duplicates = true
    hide_duplicate_count = false
    show_indicators = yes
    icon_position = left
    max_icon_size = 32
    sticky_history = yes
    history_length = 20
    browser = /usr/bin/brave-browser
    always_run_script = true
    title = Dunst
    class = Dunst
    corner_radius = 8

[urgency_low]
    background = "#1d2021"
    foreground = "#ebdbb2"
    timeout = 10

[urgency_normal]
    background = "#1d2021"
    foreground = "#ebdbb2"
    timeout = 10

[urgency_critical]
    background = "#1d2021"
    foreground = "#cc241d"
    frame_color = "#cc241d"
    timeout = 0
EOF

# Install Dunst Nord config
echo "Installing Dunst Nord configuration..."
cat << 'EOF' > ~/.config/dunst/dunstrc-nord
[global]
    monitor = 0
    follow = mouse
    geometry = "300x5-10+40"
    progress_bar = true
    progress_bar_height = 10
    progress_bar_frame_width = 1
    progress_bar_min_width = 150
    progress_bar_max_width = 300
    indicate_hidden = yes
    shrink = no
    transparency = 10
    notification_height = 0
    separator_height = 2
    padding = 8
    horizontal_padding = 8
    frame_width = 2
    frame_color = "#5e81ac"
    separator_color = frame
    sort = yes
    idle_threshold = 120
    font = FiraCode Nerd Font 10
    line_height = 0
    markup = full
    format = "<b>%s</b>\n%b"
    alignment = left
    vertical_alignment = center
    show_age_threshold = 60
    word_wrap = yes
    ignore_newline = no
    stack_duplicates = true
    hide_duplicate_count = false
    show_indicators = yes
    icon_position = left
    max_icon_size = 32
    sticky_history = yes
    history_length = 20
    browser = /usr/bin/brave-browser
    always_run_script = true
    title = Dunst
    class = Dunst
    corner_radius = 8

[urgency_low]
    background = "#2e3440"
    foreground = "#d8dee9"
    timeout = 10

[urgency_normal]
    background = "#2e3440"
    foreground = "#d8dee9"
    timeout = 10

[urgency_critical]
    background = "#2e3440"
    foreground = "#bf616a"
    frame_color = "#bf616a"
    timeout = 0
EOF

# Set Gruvbox as default theme
~/.config/sway/switch-theme.sh gruvbox

# Create keybindings cheat sheet
cat << 'EOF' > ~/.config/sway/keybindings.txt
Sway Keybindings Cheat Sheet
=============================

Applications:
  Super + Return      Terminal (Alacritty)
  Super + D           App launcher (Wofi)
  Super + Shift + B   Browser (Brave)
  Super + Shift + F   File manager (Thunar)

Window Management:
  Super + Q           Close window
  Super + F           Fullscreen toggle
  Super + Shift+Space Float/Tile toggle
  Super + A           Focus parent
  
Layouts:
  Super + B           Horizontal split
  Super + V           Vertical split
  Super + S           Stacking layout
  Super + W           Tabbed layout
  Super + E           Toggle split layout

Focus (Vim keys or arrows):
  Super + H/Left      Focus left
  Super + J/Down      Focus down
  Super + K/Up        Focus up
  Super + L/Right     Focus right

Move Windows:
  Super + Shift + H/Left    Move left
  Super + Shift + J/Down    Move down
  Super + Shift + K/Up      Move up
  Super + Shift + L/Right   Move right

Workspaces:
  Super + 1-9         Switch to workspace
  Super + Shift + 1-9 Move window to workspace

Utilities:
  Print               Screenshot area
  Shift + Print       Screenshot to file
  Super + Print       Full screenshot
  Super + L           Lock screen
  Super + R           Resize mode

System:
  Super + Shift + C   Reload config
  Super + Shift + E   Exit Sway

Volume/Brightness:
  XF86AudioRaiseVolume    Volume up
  XF86AudioLowerVolume    Volume down
  XF86AudioMute           Mute toggle
  XF86MonBrightnessUp     Brightness up
  XF86MonBrightnessDown   Brightness down

Theme Switching:
  ~/.config/sway/switch-theme.sh gruvbox
  ~/.config/sway/switch-theme.sh nord
EOF

echo "✓ Dotfiles applied successfully"
echo ""
echo "Configurations installed:"
echo "  - Sway: ~/.config/sway/config"
echo "  - Waybar: ~/.config/waybar/ (Gruvbox + Nord)"
echo "  - Alacritty: ~/.config/alacritty/ (Gruvbox + Nord)"
echo "  - Wofi: ~/.config/wofi/ (Gruvbox + Nord)"
echo "  - Dunst: ~/.config/dunst/ (Gruvbox + Nord)"
echo ""
echo "Default theme: Gruvbox"
echo ""
echo "To switch themes:"
echo "  ~/.config/sway/switch-theme.sh gruvbox"
echo "  ~/.config/sway/switch-theme.sh nord"
echo ""
echo "Keybindings cheat sheet: ~/.config/sway/keybindings.txt"
