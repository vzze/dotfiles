local terminal = "kitty"
local menu = "~/.config/rofi/launchers/type-3/launcher.sh"
local pass = "tessen"

local mainMod = "SUPER"

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + P"     , hl.dsp.exec_cmd(pass))
hl.bind(mainMod .. " + D"     , hl.dsp.exec_cmd(menu))

hl.bind(mainMod .. " + Q"     , hl.dsp.window.close())
hl.bind(mainMod .. " + F"     , hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + Space" , hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + T"     , hl.dsp.window.pseudo())

-- hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.resize({ x =  10, y =   0 }))
-- hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.resize({ x = -10, y =   0 }))
-- hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.resize({ x =   0, y = -10 }))
-- hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.resize({ x =   0, y =  10 }))

hl.bind(mainMod .. " + left" , hl.dsp.focus({ direction = "left"  }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up"   , hl.dsp.focus({ direction = "up"    }))
hl.bind(mainMod .. " + down" , hl.dsp.focus({ direction = "down"  }))

hl.bind(mainMod .. " + SHIFT + left" , hl.dsp.window.move({ direction = "left"  }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up"   , hl.dsp.window.move({ direction = "up"    }))
hl.bind(mainMod .. " + SHIFT + down" , hl.dsp.window.move({ direction = "down"  }))

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left"  }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up"    }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down"  }))

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left"  }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up"    }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down"  }))

for ws_num, bind in ipairs({ "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "Z", "X", "C", "V", "B" }) do
    hl.bind(mainMod .. " + " .. bind, hl.dsp.focus({ workspace = ws_num }))
    hl.bind(mainMod .. " + SHIFT + " .. bind, hl.dsp.window.move({ workspace = ws_num }))
end

hl.bind(mainMod .. " + S"        , hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up"  , hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume" , hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume" , hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")     , { locked = true, repeating = true })
hl.bind("XF86AudioMute"        , hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")    , { locked = true, repeating = true })
hl.bind("XF86AudioMicMute"     , hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")  , { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp"  , hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+")                 , { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-")                 , { locked = true, repeating = true })

hl.bind("XF86AudioNext" , hl.dsp.exec_cmd("playerctl next")      , { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay" , hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev" , hl.dsp.exec_cmd("playerctl previous")  , { locked = true })

hl.bind("Print", hl.dsp.exec_cmd("slurp | grim -g - - | wl-copy"))
