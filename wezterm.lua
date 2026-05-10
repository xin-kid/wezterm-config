-- ~/.config/wezterm/wezterm.lua
local wezterm = require("wezterm")
local act     = wezterm.action
local config  = wezterm.config_builder()

-- ══════════════════════════════════════════════════════════════════
--  颜色主题：Cobalt2（从 Tabby 移植）
-- ══════════════════════════════════════════════════════════════════
config.color_scheme = "Cobalt2"

config.color_schemes = {
  ["Cobalt2"] = {
    foreground    = "#ffffff",
    background    = "#132738",

    cursor_bg     = "#f0cc09",
    cursor_fg     = "#132738",
    cursor_border = "#f0cc09",

    selection_fg  = "#132738",
    selection_bg  = "#f0cc09",

    scrollbar_thumb = "#1460d2",
    split           = "#1460d2",

    ansi = {
      "#000000",  -- black
      "#ff0000",  -- red
      "#38de21",  -- green
      "#ffe50a",  -- yellow
      "#1460d2",  -- blue
      "#ff005d",  -- magenta
      "#00bbbb",  -- cyan
      "#bbbbbb",  -- white
    },

    brights = {
      "#555555",  -- bright black
      "#f40e17",  -- bright red
      "#3bd01d",  -- bright green
      "#edc809",  -- bright yellow
      "#5555ff",  -- bright blue
      "#ff55ff",  -- bright magenta
      "#6ae3fa",  -- bright cyan
      "#ffffff",  -- bright white
    },
  },
}

-- ══════════════════════════════════════════════════════════════════
--  字体（与 Tabby 保持一致）
-- ══════════════════════════════════════════════════════════════════
config.font = wezterm.font({ family = "JetBrainsMono Nerd Font", weight = "Medium" })
config.unicode_version = 14
config.font_size = 11.0

-- ══════════════════════════════════════════════════════════════════
--  窗口外观
-- ══════════════════════════════════════════════════════════════════
config.window_background_opacity    = 0.94
config.window_decorations           = "INTEGRATED_BUTTONS|RESIZE"
config.integrated_title_button_style     = "Windows"
config.integrated_title_button_alignment = "Right"
config.window_padding               = { left = 6, right = 6, top = 6, bottom = 6 }
config.enable_scroll_bar            = false
config.scrollback_lines             = 10000

config.window_frame = {
  active_titlebar_bg   = "#0d1f2d",
  inactive_titlebar_bg = "#0d1f2d",
  button_fg            = "#cccccc",
  button_bg            = "#0d1f2d",
  button_hover_fg      = "#ffffff",
  button_hover_bg      = "#1460d2",
}

-- 光标闪烁
config.default_cursor_style         = "BlinkingBlock"
config.cursor_blink_rate            = 500
config.cursor_blink_ease_in         = "Constant"
config.cursor_blink_ease_out        = "Constant"

-- Tab 栏
config.use_fancy_tab_bar            = true
config.hide_tab_bar_if_only_one_tab = false
config.tab_bar_at_bottom            = false
config.tab_max_width                = 36
config.show_tab_index_in_tab_bar    = false
config.switch_to_last_active_tab_when_closing_tab = true

-- ══════════════════════════════════════════════════════════════════
--  默认启动 WSL Ubuntu，进入 WSL Home 目录
-- ══════════════════════════════════════════════════════════════════
config.default_prog = { "wsl.exe", "-d", "Ubuntu", "--cd", "~" }

-- ══════════════════════════════════════════════════════════════════
--  鼠标：Ctrl + 点击链接
-- ══════════════════════════════════════════════════════════════════
config.hyperlink_rules = wezterm.default_hyperlink_rules()

-- ══════════════════════════════════════════════════════════════════
--  快捷键
-- ══════════════════════════════════════════════════════════════════
config.disable_default_key_bindings = true

config.keys = {

  -- ── 编辑 ─────────────────────────────────────────────────────
  { key = "c",          mods = "CTRL",            action = act.SendKey { key = "c", mods = "CTRL" } },
  { key = "c",          mods = "CTRL|SHIFT",       action = act.CopyTo "Clipboard" },
  { key = "v",          mods = "CTRL|SHIFT",       action = act.PasteFrom "Clipboard" },
  { key = "Insert",     mods = "SHIFT",            action = act.PasteFrom "Clipboard" },
  { key = "a",          mods = "CTRL|SHIFT",       action = act.SelectTextAtMouseCursor "Line" },
  { key = "f",          mods = "CTRL|SHIFT",       action = act.Search { CaseSensitiveString = "" } },
  { key = "Backspace",  mods = "CTRL|SHIFT",       action = act.SendKey { key = "u", mods = "CTRL" } },

  -- ── 缩放 ─────────────────────────────────────────────────────
  { key = "=",          mods = "CTRL",             action = act.IncreaseFontSize },
  { key = "=",          mods = "CTRL|SHIFT",       action = act.IncreaseFontSize },
  { key = "-",          mods = "CTRL",             action = act.DecreaseFontSize },
  { key = "-",          mods = "CTRL|SHIFT",       action = act.DecreaseFontSize },
  { key = "0",          mods = "CTRL",             action = act.ResetFontSize },

  -- ── 滚动 ─────────────────────────────────────────────────────
  { key = "PageUp",     mods = "CTRL",             action = act.ScrollToTop },
  { key = "End",        mods = "CTRL|SHIFT",       action = act.ScrollToBottom },
  { key = "PageUp",     mods = "ALT",              action = act.ScrollByPage(-1) },
  { key = "PageDown",   mods = "ALT",              action = act.ScrollByPage(1) },

  -- ── 光标移动（透传给 Shell）──────────────────────────────────
  { key = "Home",       mods = "NONE",             action = act.SendKey { key = "Home" } },
  { key = "End",        mods = "NONE",             action = act.SendKey { key = "End" } },
  { key = "LeftArrow",  mods = "CTRL",             action = act.SendKey { key = "LeftArrow",  mods = "CTRL" } },
  { key = "RightArrow", mods = "CTRL",             action = act.SendKey { key = "RightArrow", mods = "CTRL" } },
  { key = "Backspace",  mods = "CTRL",             action = act.SendKey { key = "Backspace",  mods = "CTRL" } },
  { key = "Delete",     mods = "CTRL",             action = act.SendKey { key = "Delete",     mods = "CTRL" } },

  -- ── 窗口 ─────────────────────────────────────────────────────
  { key = "n",          mods = "CTRL|SHIFT",       action = act.SpawnWindow },
  { key = "F11",        mods = "NONE",             action = act.ToggleFullScreen },
  { key = "Enter",      mods = "ALT",              action = act.ToggleFullScreen },
  { key = ",",          mods = "CTRL",             action = act.ShowDebugOverlay },

  -- ── Tab 管理 ─────────────────────────────────────────────────
  { key = "t",          mods = "CTRL|SHIFT",       action = act.SpawnTab "CurrentPaneDomain" },
  { key = "w",          mods = "CTRL|SHIFT",       action = act.CloseCurrentTab { confirm = false } },
  { key = "RightArrow", mods = "CTRL|SHIFT",       action = act.ActivateTabRelative(1) },
  { key = "Tab",        mods = "CTRL",             action = act.ActivateTabRelative(1) },
  { key = "LeftArrow",  mods = "CTRL|SHIFT",       action = act.ActivateTabRelative(-1) },
  { key = "Tab",        mods = "CTRL|SHIFT",       action = act.ActivateTabRelative(-1) },
  { key = "PageUp",     mods = "CTRL|SHIFT",       action = act.MoveTabRelative(-1) },
  { key = "PageDown",   mods = "CTRL|SHIFT",       action = act.MoveTabRelative(1) },

  { key = "r",          mods = "CTRL|SHIFT",
    action = act.PromptInputLine {
      description = "重命名当前 Tab",
      action = wezterm.action_callback(function(window, _, line)
        if line then window:active_tab():set_title(line) end
      end),
    }
  },

  { key = "1", mods = "ALT", action = act.ActivateTab(0) },
  { key = "2", mods = "ALT", action = act.ActivateTab(1) },
  { key = "3", mods = "ALT", action = act.ActivateTab(2) },
  { key = "4", mods = "ALT", action = act.ActivateTab(3) },
  { key = "5", mods = "ALT", action = act.ActivateTab(4) },
  { key = "6", mods = "ALT", action = act.ActivateTab(5) },
  { key = "7", mods = "ALT", action = act.ActivateTab(6) },
  { key = "8", mods = "ALT", action = act.ActivateTab(7) },
  { key = "9", mods = "ALT", action = act.ActivateTab(8) },
  { key = "0", mods = "ALT", action = act.ActivateTab(9) },

  -- ── Pane（分屏）─────────────────────────────────────────────
  { key = "s",          mods = "CTRL|SHIFT",
    action = act.SplitHorizontal { domain = "CurrentPaneDomain" } },
  { key = "d",          mods = "CTRL|SHIFT",
    action = act.SplitVertical { domain = "CurrentPaneDomain" } },

  { key = "RightArrow", mods = "CTRL|ALT",         action = act.ActivatePaneDirection "Right" },
  { key = "LeftArrow",  mods = "CTRL|ALT",         action = act.ActivatePaneDirection "Left"  },
  { key = "UpArrow",    mods = "CTRL|ALT",         action = act.ActivatePaneDirection "Up"    },
  { key = "DownArrow",  mods = "CTRL|ALT",         action = act.ActivatePaneDirection "Down"  },
  { key = "[",          mods = "CTRL|ALT",         action = act.ActivatePaneDirection "Prev"  },
  { key = "]",          mods = "CTRL|ALT",         action = act.ActivatePaneDirection "Next"  },
  { key = "Enter",      mods = "CTRL|ALT",         action = act.TogglePaneZoomState },

  { key = "p",          mods = "CTRL|SHIFT",       action = act.ActivateCommandPalette },

  { key = "b",          mods = "CTRL|SHIFT",
    action = act.SpawnCommandInNewTab { args = { "pwsh.exe" } } },

  { key = "i",          mods = "CTRL|SHIFT",
    action = wezterm.action_callback(function(window, _)
      window:toast_notification("提示", "WezTerm 暂不原生支持 broadcast 输入", nil, 3000)
    end)
  },

}

-- ══════════════════════════════════════════════════════════════════
--  鼠标绑定
-- ══════════════════════════════════════════════════════════════════
config.mouse_bindings = {
  {
    event  = { Up = { streak = 1, button = "Left" } },
    mods   = "CTRL",
    action = act.OpenLinkAtMouseCursor,
  },
  {
    event  = { Down = { streak = 1, button = "Right" } },
    mods   = "NONE",
    action = act.PasteFrom "Clipboard",
  },
}

-- ══════════════════════════════════════════════════════════════════
--  Tab 标题：完全参照 wezterm-config/events/tab-title.lua
-- ══════════════════════════════════════════════════════════════════
local SEMI_LEFT    = ""
local SEMI_RIGHT   = ""
local GLYPH_CIRCLE = "󰇷 "
local GLYPH_ADMIN  = "󰖳 "

local tab_colors = {
  default = { bg = "#006b7a", fg = "#ffffff" },  -- 非活动：深青，来自 cyan #00bbbb 的暗色
  active  = { bg = "#1460d2", fg = "#ffffff" },  -- 活动：主题蓝
  hover   = { bg = "#1a7a8a", fg = "#ffffff" },  -- 悬停：稍亮的青
}
local BAR_BG = "#0d1f2d"

local function set_process_name(s)
  return s:gsub("(.*[/\\])(.*)", "%2"):gsub("%.exe$", "")
end

-- 判断是否为 WSL（Windows 侧进程名为 wslhost，或 Linux 侧路径以 / 开头）
local function is_wsl_process(raw_path, proc_name)
  return proc_name == "wslhost" or proc_name == "wsl" or raw_path:match("^/") ~= nil
end

local function set_title(process_name, static_title, active_title, max_width, inset, is_wsl)
  inset = inset or 6
  local title
  if #static_title > 0 then
    title = "󰌪  " .. static_title .. " - " .. " "
  elseif is_wsl then
    local shell_title = (active_title and #active_title > 0) and active_title or "WSL"
    title = "󰕈  WSL " .. shell_title .. " - " .. " "
  elseif #process_name > 0 then
    title = "  " .. process_name .. " - " .. " "
  else
    title = "󰌽  " .. active_title .. " - " .. " "
  end
  if #title > max_width - inset then
    title = wezterm.truncate_right(title, #title - (#title - max_width + inset))
  end
  return title
end

local function check_if_admin(p)
  return p:match("^Administrator: ") ~= nil
end

wezterm.on("format-tab-title", function(tab, _, _, _, hover, max_width)
  local cells = {}
  local function push(bg, fg, attribute, text)
    table.insert(cells, { Background = { Color = bg } })
    table.insert(cells, { Foreground = { Color = fg } })
    table.insert(cells, { Attribute = attribute })
    table.insert(cells, { Text = text })
  end

  local process_name = set_process_name(tab.active_pane.foreground_process_name)
  local is_admin     = check_if_admin(tab.active_pane.title)
  local is_wsl       = is_wsl_process(tab.active_pane.foreground_process_name, process_name:lower())
  local title        = set_title(process_name, tab.tab_title, tab.active_pane.title, max_width, is_admin and 8 or nil, is_wsl)

  local c = tab.is_active and tab_colors.active or (hover and tab_colors.hover or tab_colors.default)

  local has_unseen = false
  for _, pane in ipairs(tab.panes) do
    if pane.has_unseen_output then has_unseen = true; break end
  end

  push(BAR_BG, c.bg, { Intensity = "Bold" }, SEMI_LEFT)
  if is_admin then
    push(c.bg, c.fg, { Intensity = "Bold" }, " " .. GLYPH_ADMIN)
  end
  push(c.bg, c.fg, { Intensity = "Bold" }, " " .. title)
  if has_unseen then
    push(c.bg, "#FF3B8B", { Intensity = "Bold" }, " " .. GLYPH_CIRCLE)
  end
  push(c.bg, c.fg, { Intensity = "Bold" }, " ")
  push(BAR_BG, c.bg, { Intensity = "Bold" }, SEMI_RIGHT)

  return cells
end)

return config
