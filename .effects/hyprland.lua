-- Arcane. Animate focus changes only, leaving idle windows still.
local active = { colors = { "rgba(49e7e4ff)", "rgba(538bc4ff)" }, angle = 45 }
local inactive = "rgba(304957bb)"
hl.config({
  general = { col = { active_border = active, inactive_border = inactive } },
  group = { col = { border_active = active, border_inactive = inactive } },
  decoration = {
    shadow = {
      enabled = true,
      range = 22,
      render_power = 3,
      color = "rgba(0cbdca60)",
      color_inactive = "rgba(02090db0)",
    },
  },
})
hl.animation({ leaf = "border", enabled = true, speed = 4.31, bezier = "easeOutQuint" })
