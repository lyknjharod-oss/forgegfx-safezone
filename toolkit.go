// Package forgegfxsafezone provides safe-zone geometry checks and WCAG luminance
// contrast helpers for 16:9 (1920x1080) Roblox game thumbnails and 1:1 (512x512) game icons.
//
// Reference specification: https://forgegfx.org/ and https://forgegfx.org/roblox-thumbnail-size
package forgegfxsafezone

import "math"

// Preset defines canvas pixel dimensions and asymmetric safe margins.
type Preset struct {
	Width, Height            int
	Top, Right, Bottom, Left float64
}

var (
	Thumbnail16x9 = Preset{Width: 1920, Height: 1080, Top: 0.08, Right: 0.08, Bottom: 0.16, Left: 0.08}
	Icon1x1       = Preset{Width: 512, Height: 512, Top: 0.10, Right: 0.10, Bottom: 0.18, Left: 0.10}
)

// CheckOverflowEdges returns any edges ("left", "top", "right", "bottom") outside the safe rectangle.
func CheckOverflowEdges(p Preset, x, y, w, h int) []string {
	minX := int(math.Round(float64(p.Width) * p.Left))
	minY := int(math.Round(float64(p.Height) * p.Top))
	maxX := int(math.Round(float64(p.Width) * (1.0 - p.Right)))
	maxY := int(math.Round(float64(p.Height) * (1.0 - p.Bottom)))

	var out []string
	if x < minX {
		out = append(out, "left")
	}
	if y < minY {
		out = append(out, "top")
	}
	if x+w > maxX {
		out = append(out, "right")
	}
	if y+h > maxY {
		out = append(out, "bottom")
	}
	return out
}
