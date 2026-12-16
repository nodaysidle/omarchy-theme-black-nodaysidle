# omarchy-theme-black-nodaysidle — Omarchy Theme

> *"Absolute pitch black, stark charcoal gray, silver data legibility, and razor-sharp aggressive neon crimson."*

A high-octane offensive cybersecurity & hacker theme for **Omarchy / Hyprland**, custom-tailored for the **nodaysidle** ecosystem. Heavily inspired by **BlackArch Linux** and haute cyberwarfare minimalism.

Engineered for extreme visual discipline and zero distraction: an unyielding baseline of absolute pitch black, stark charcoal framing, silver monospaced data typography, and a sharp, bleeding crimson/blood-red color accent.

![omarchy-theme-black-nodaysidle Preview](preview.png)

---

## Design System & Color Tokens

Anchored in an absolute pitch-black ground (`#000000`) paired with surgical silver typography (`#E0E0E0`) and an aggressive neon crimson / blood-red hierarchy:

| Token | Hex | Role in Ecosystem |
| :--- | :--- | :--- |
| **Pitch Black Ground** | `#000000` | Absolute zero luminance base (OLED pitch black) |
| **Charcoal Surface** | `#121212` | Inactive window borders, secondary sunken surfaces |
| **Subdued Carbon** | `#1A1A1A` | Menu cards, selection highlights, separator acrylic |
| **Neon Crimson** | `#CC0000` | Primary accent, active border start, cursor focus |
| **Dark Blood Red** | `#800000` | Active border transition, muted accents, escapes |
| **Alert Red** | `#FF1A1A` | Critical urgency, destructive triggers, hover glow |
| **Monospace Silver** | `#E0E0E0` | Primary high-contrast text & Fish commands |
| **Stark White** | `#FFFFFF` | Bright highlight beacon & selection foreground |
| **Charcoal Ash** | `#555555` | Line numbers, code comments, subtle metadata |
| **Muted Telemetry** | `#A0A0A0` | Secondary labels, string quotes, graph readouts |

---

## Key Architectural Features

### 1. Sharp Digital Brutalism (`rounding = 0`)
All rounded window geometry is completely stripped away (`rounding = 0`, `rounding_power = 1.0`). Window borders snap with zero curvature, accompanied by an aggressive zero-lag animation curve (`digitalSnap`) designed for high-refresh gaming and workstation displays (Samsung Odyssey G5 @ 165Hz).

### 2. The Crimson Blade (45° Active Gradient Border)
The focused window is outlined by a 2px razor-sharp 45° gradient flowing from **Neon Crimson (`#CC0000`)** down to **Dark Blood Red (`#800000`)**:
* **Inactive Windows:** Solid dark charcoal (`#121212`) hairline framing that recedes quietly into the background.
* **Focus Isolation:** Background windows drop to `0.85` opacity with `0.20` dimming to keep optical attention locked onto the active terminal.

### 3. Ghostty & Herdr Cockpit Integration
Engineered from the ground up for **Ghostty** and the **Herdr** AI agent supervisor:
* **Solid Pitch Black:** Ghostty drops its background opacity to 1.0 (`background-opacity = 1.0`, `background = #000000`) to eliminate translucent wash and maximize contrast.
* **Crimson Block Cursor:** Bright `#CC0000` cursor against pure black.
* **Live Hot-Reload:** Automatic `SIGUSR2` signal delivery upon theme activation.
* **Workspace Window Rules:** Dedicated opacity matching for `com.mitchellh.ghostty` and `title = "^Herdr.*"`.

### 4. Redone Wayland Menu Bar Surfaces
[`shell.toml`](shell.toml) completely reskins the Omarchy Quickshell Wayland bar:
* **Pitch Black Lintel:** `background = "#000000"` with `background-alpha = 1.00`.
* **Laser Crimson Rim:** 1px solid crimson border (`#CC0000`) separating the bar from the workspace.
* **Sharp Controls & Cards:** Dropdowns, popovers, tooltips, and OSD panels inherit zero-softening solid pitch black with crimson outlines.

### 5. Fish Shell Dynamic Syntax Highlighting
Integrated lifecycle hook (`hooks/omarchy-theme-black-nodaysidle`) hooks into Fish shell syntax coloring:
* **Commands:** Silver (`e0e0e0 --bold`)
* **Errors & Redirections:** Aggressive Crimson (`cc0000 --bold`)
* **Keywords & Operators:** Blood Red (`cc0000` / `800000`)
* **Selections:** Dark Charcoal (`1a1a1a`)

### 6. Curated Native 2560x1440 Wallpapers
Includes 5 bespoke 2560x1440 wallpapers generated for high-DPI displays:
- `01-blackarch-wingskull-pitch.png`: Authentic BlackArch Winged Skull emblem centered on pitch black with precision crimson HUD crosshairs and telemetry.
- `02-black-nodaysidle-cyber-grid.png`: 3D perspective wireframe grid with a glowing neon crimson horizon laser.
- `03-black-nodaysidle-redline-hud.png`: Minimalist tactical reticle and angular bracket telemetry.
- `04-black-nodaysidle-hex-lattice.png`: Stealth carbon hex lattice with glowing crimson data conduits.
- `05-black-nodaysidle-monolith-bleed.png`: Brutalist pitch-black ground with a vertical razor crimson bleed stripe and monospaced telemetry.

---

## Installation & Activation

### 1. Register the Theme
Clone and run the installer from inside the repository:

```bash
git clone https://github.com/nodaysidle/omarchy-theme-black-nodaysidle.git
cd omarchy-theme-black-nodaysidle
chmod +x install uninstall hooks/omarchy-theme-black-nodaysidle
./install
```

### 2. Activate with Omarchy
```bash
omarchy theme set omarchy-theme-black-nodaysidle
```

### 3. Cycle Wallpapers
```bash
omarchy theme bg next
```
*(or press `Super + Ctrl + Space` for the visual wallpaper picker)*

---

## File Architecture

```
omarchy-theme-black-nodaysidle/
├── colors.toml               # Master color tokens for Omarchy templates
├── hyprland.lua              # 45° crimson gradient, rounding = 0, digitalSnap curve
├── shell.toml                # Redone Wayland bar, controls, popups, and OSD
├── ghostty.conf              # Ghostty terminal palette, 1.0 opacity & crimson cursor
├── foot.ini                  # Foot terminal fallback config
├── btop.theme                # Telemetry skin for system monitoring
├── preview.png               # Screenshot for Omarchy theme picker
├── install / uninstall       # Symlink & hook registration scripts
├── hooks/
│   └── omarchy-theme-black-nodaysidle # Omarchy theme-set lifecycle hook (Fish/Ghostty/Herdr)
└── backgrounds/              # Five native 2560x1440 BlackArch cyber wallpapers
```

---

## Built for NODAYSIDLE
Part of the [nodaysidle](https://github.com/nodaysidle) workspace — relentless shipping, zero compromise.

Made by NODAYSIDLE — see also Kureksistant, voice control for Hyprland: https://github.com/nodaysidle/kureksistant
