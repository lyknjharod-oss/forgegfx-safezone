# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "forgegfx_safezone"
  spec.version       = "0.1.0"
  spec.authors       = ["Lyknj Harod"]
  spec.email         = ["lyknjharod@gmail.com"]
  spec.summary       = 'Safe-zone bounding checks and WCAG contrast helpers for 16:9 Roblox thumbnails and 1:1 game icons.'
  spec.description   = 'Resolution preset definitions, asymmetric mobile UI badge safe-zone checks, and WCAG luminance contrast helpers for 1920x1080 (16:9) game thumbnails and 512x512 (1:1) game icons. Built alongside ForgeGFX (https://forgegfx.org/). Independent tool, not affiliated with Roblox Corporation.'
  spec.homepage      = "https://forgegfx.org/"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = "https://forgegfx.org/"
  spec.metadata["documentation_uri"] = "https://forgegfx.org/roblox-thumbnail-size"

  spec.files         = ["README.md", "LICENSE.txt", "lib/forgegfx_safezone.rb"]
  spec.extra_rdoc_files = ["README.md", "LICENSE.txt"]
  spec.rdoc_options  = ["--main", "README.md"]
  spec.require_paths = ["lib"]
end
