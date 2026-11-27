-- Hyprland rules for the Noctalia shell, installed by the omarchy Home Manager
-- module as ~/.config/hypr/shell.lua when `omarchy.shell = "noctalia"` and
-- loaded from hypr/hyprland.lua.

-- Blur behind Noctalia's surfaces, and let Noctalia run its own animations.
hl.layer_rule({
  name = "noctalia",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
  ignore_alpha = 0.5,
  blur = true,
  blur_popups = true,
})

-- Noctalia's settings window is a normal toplevel; float it like a dialog.
hl.window_rule({
  match = { class = "dev.noctalia.Noctalia" },
  float = true,
  size = { 1080, 920 },
})
