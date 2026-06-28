local wezterm = require("wezterm")
local act = wezterm.action
local config = wezterm.config_builder()

-- =========================================================
-- 1. APPEARANCE & RENDERING (Linux Optimized)
-- =========================================================
config.color_scheme = "Gruber (base16)" -- "Gruber (base16)"

--Font
config.font = wezterm.font("Iosevka Nerd Font", { weight = 600 })
config.font_size = 13 -- 11.5 for iosevka
config.line_height = 1.0
config.automatically_reload_config = true
config.background=000000

-- Linux rendering tweaks (replacing Windows-specific freetype settings)
config.front_end = "OpenGL"
config.underline_thickness = '1pt'


-- PADDING
config.window_padding = {
    left = "1cell",
    right = "1cell",
    top = "0.5cell",
    bottom = "0.5cell",
}

-- PERFORMANCE
config.max_fps = 144
config.animation_fps = 60
config.cursor_blink_rate = 250

-- TRANSPARENCY
config.window_background_opacity = 1 -- Slightly higher for better readability on Linux
-- Removed win32_system_backdrop as it's Windows-only

-- UI

config.window_decorations = "NONE" -- Standard for clean Linux look
--config.enable_wayland= false
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.hide_tab_bar_if_only_one_tab = true

-- Remove the minimize, maximize, and close buttons from the tab bar
config.integrated_title_buttons = {}
config.show_new_tab_button_in_tab_bar = false

-- =========================================================
-- 2. SHELL SETUP
-- =========================================================
config.default_domain = "local"
config.default_prog = { '/usr/bin/zsh', '-l' } -- Explicit path to Zsh on Fedora

-- =========================================================
-- 3. KEYBINDINGS (Leader: Ctrl + Space)
-- =========================================================
config.leader = { key = "Space", mods = "CTRL", timeout_milliseconds = 1000 }

config.keys = {
    -- FULLSCREEN
    { key = "Enter",      mods = "ALT",        action = act.ToggleFullScreen },

    -- SPLITS
    { key = "\\",         mods = "LEADER",     action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
    { key = "-",          mods = "LEADER",     action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },

    -- NAVIGATION
    { key = "h",          mods = "LEADER",     action = act.ActivatePaneDirection("Left") },
    { key = "l",          mods = "LEADER",     action = act.ActivatePaneDirection("Right") },
    { key = "k",          mods = "LEADER",     action = act.ActivatePaneDirection("Up") },
    { key = "j",          mods = "LEADER",     action = act.ActivatePaneDirection("Down") },

    -- RESIZING
    { key = "LeftArrow",  mods = "LEADER",     action = act.AdjustPaneSize({ "Left", 5 }) },
    { key = "RightArrow", mods = "LEADER",     action = act.AdjustPaneSize({ "Right", 5 }) },
    { key = "UpArrow",    mods = "LEADER",     action = act.AdjustPaneSize({ "Up", 5 }) },
    { key = "DownArrow",  mods = "LEADER",     action = act.AdjustPaneSize({ "Down", 5 }) },

    -- CLIPBOARD (Explicitly Linux standard)
    { key = "c",          mods = "CTRL|SHIFT", action = act.CopyTo("Clipboard") },
    { key = "v",          mods = "CTRL|SHIFT", action = act.PasteFrom("Clipboard") },

    -- UTILITIES
    { key = "z",          mods = "LEADER",     action = act.TogglePaneZoomState },
    { key = "c",          mods = "LEADER",     action = act.SpawnTab("CurrentPaneDomain") },
    { key = "x",          mods = "LEADER",     action = act.CloseCurrentPane({ confirm = true }) },

    -- WORKSPACES
    {
        key = "t",
        mods = "LEADER|CTRL",
        action = act.PromptInputLine({
            description = wezterm.format({
                { Attribute = { Intensity = "Bold" } },
                { Text = "New workspace name: " },
            }),
            action = wezterm.action_callback(function(window, pane, line)
                if line then
                    window:perform_action(act.SwitchToWorkspace({ name = line }), pane)
                end
            end),
        })
    },
    { key = "w", mods = "LEADER", action = act.ShowLauncherArgs({ flags = "WORKSPACES" }) },
}

return config

