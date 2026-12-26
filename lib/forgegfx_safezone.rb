# frozen_string_literal: true

# Safe-zone geometry and WCAG contrast utilities for 16:9 game thumbnails and 1:1 game icons.
# Reference tool: https://forgegfx.org/
module ForgegfxSafezone
  VERSION = "0.1.0"

  PRESETS = {
    thumbnail_16_9: { width: 1920, height: 1080, top: 0.08, right: 0.08, bottom: 0.16, left: 0.08 },
    icon_1_1:       { width: 512,  height: 512,  top: 0.10, right: 0.10, bottom: 0.18, left: 0.10 }
  }.freeze

  def self.check_safe_zone(preset:, box:)
    spec = PRESETS.fetch(preset.to_sym) { raise ArgumentError, "Unknown preset: #{preset}" }
    min_x = (spec[:width] * spec[:left]).round
    min_y = (spec[:height] * spec[:top]).round
    max_x = (spec[:width] * (1.0 - spec[:right])).round
    max_y = (spec[:height] * (1.0 - spec[:bottom])).round

    edges = []
    edges << :left   if box[:x] < min_x
    edges << :top    if box[:y] < min_y
    edges << :right  if box[:x] + box[:width] > max_x
    edges << :bottom if box[:y] + box[:height] > max_y

    { violated: !edges.empty?, overflow_edges: edges, safe_rect: { x: min_x, y: min_y, width: max_x - min_x, height: max_y - min_y } }
  end

  def self.contrast_ratio(rgb_a, rgb_b)
    la = relative_luminance(*rgb_a)
    lb = relative_luminance(*rgb_b)
    lighter, darker = [la, lb].minmax.reverse
    ((lighter + 0.05) / (darker + 0.05)).round(2)
  end

  def self.relative_luminance(r, g, b)
    lin = [r, g, b].map do |ch|
      c = ch / 255.0
      c <= 0.04045 ? (c / 12.92) : (((c + 0.055) / 1.055)**2.4)
    end
    (0.2126 * lin[0]) + (0.7152 * lin[1]) + (0.0722 * lin[2])
  end
end
