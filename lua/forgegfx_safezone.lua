local M = {}

M.PRESETS = {
  thumbnail_16_9 = { w = 1920, h = 1080, top = 0.08, right = 0.07, bottom = 0.18, left = 0.07 },
  icon_1_1 = { w = 512, h = 512, top = 0.10, right = 0.10, bottom = 0.16, left = 0.10 },
}

function M.check_safe_zone(preset_name, x, y, bw, bh)
  local p = M.PRESETS[preset_name] or M.PRESETS.thumbnail_16_9
  local min_x, min_y = p.w * p.left, p.h * p.top
  local max_x, max_y = p.w * (1.0 - p.right), p.h * (1.0 - p.bottom)
  local violated = (x < min_x) or (y < min_y) or (x + bw > max_x) or (y + bh > max_y)
  return { violated = violated, min_x = min_x, min_y = min_y, max_x = max_x, max_y = max_y }
end

return M
