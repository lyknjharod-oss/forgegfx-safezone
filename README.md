# ForgeGFX Safe-Zone & Contrast Utilities (`forgegfx_safezone`)

Zero-dependency geometry and WCAG relative-luminance contrast helpers for `1920x1080` (`16:9`) Roblox game thumbnails and `512x512` (`1:1`) square game icons, maintained alongside [ForgeGFX](https://forgegfx.org/).

> **Disclaimer**: Independent creator utility, not affiliated with Roblox Corporation.

## Features

- Standard `16:9` (`1920x1080`) and `1:1` (`512x512`) canvas presets with asymmetric bottom safe-zone margins (`16%–18%`) to prevent mobile UI badge clipping
- Pure bounding-box overflow edge detector (`:top`, `:right`, `:bottom`, `:left`)
- WCAG 2.1 sRGB relative luminance and contrast ratio calculator for title text overlays

## Quick Usage (Ruby)

```ruby
require "forgegfx_safezone"

result = ForgegfxSafezone.check_safe_zone(
  preset: :thumbnail_16_9,
  box: { x: 200, y: 120, width: 1520, height: 640 }
)
puts result[:violated] # => false
```

## Official Dimension Specifications & Free Creator Tools

- **ForgeGFX AI Roblox Thumbnail & Icon Maker**: [https://forgegfx.org/](https://forgegfx.org/)
- **Roblox Thumbnail Size Specification (`1920x1080` / `16:9`)**: [https://forgegfx.org/roblox-thumbnail-size](https://forgegfx.org/roblox-thumbnail-size)
- **Roblox Game Icon Size Guide (`512x512` / `1:1`)**: [https://forgegfx.org/roblox-icon-size](https://forgegfx.org/roblox-icon-size)
- **Roblox Image ID Lookup & Decal Browser**: [https://forgegfx.org/image-id-roblox](https://forgegfx.org/image-id-roblox)
- **Best Roblox Thumbnail Maker Comparison**: [https://forgegfx.org/best-roblox-thumbnail-maker](https://forgegfx.org/best-roblox-thumbnail-maker)

## License

MIT License.
