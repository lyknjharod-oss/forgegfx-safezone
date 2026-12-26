//! Safe-zone bounding validation and WCAG 2.1 contrast helpers for `1920x1080` (`16:9`)
//! game thumbnails and `512x512` (`1:1`) square game icons.
//!
//! Reference specifications: [ForgeGFX](https://forgegfx.org/) ·
//! [Roblox Thumbnail Size Guide](https://forgegfx.org/roblox-thumbnail-size) ·
//! [Roblox Icon Size Guide](https://forgegfx.org/roblox-icon-size) ·
//! [Roblox Image ID Utility](https://forgegfx.org/image-id-roblox).
//!
//! *Independent creator utility, not affiliated with Roblox Corporation.*

/// Canvas preset with asymmetric safe-zone ratios.
#[derive(Debug, Clone, Copy)]
pub struct SafePreset {
    pub width: u32,
    pub height: u32,
    pub top: f64,
    pub right: f64,
    pub bottom: f64,
    pub left: f64,
}

pub const THUMBNAIL_16_9: SafePreset = SafePreset {
    width: 1920,
    height: 1080,
    top: 0.08,
    right: 0.08,
    bottom: 0.16,
    left: 0.08,
};

pub const ICON_1_1: SafePreset = SafePreset {
    width: 512,
    height: 512,
    top: 0.10,
    right: 0.10,
    bottom: 0.18,
    left: 0.10,
};

/// Returns `true` if the bounding box `(x, y, w, h)` fits strictly inside the preset's safe zone.
pub fn is_within_safe_zone(preset: SafePreset, x: u32, y: u32, w: u32, h: u32) -> bool {
    let min_x = (preset.width as f64 * preset.left).round() as u32;
    let min_y = (preset.height as f64 * preset.top).round() as u32;
    let max_x = (preset.width as f64 * (1.0 - preset.right)).round() as u32;
    let max_y = (preset.height as f64 * (1.0 - preset.bottom)).round() as u32;
    x >= min_x && y >= min_y && (x + w) <= max_x && (y + h) <= max_y
}
