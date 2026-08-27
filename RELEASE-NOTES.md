# Koollook 0.7.6

Plasma 6 only. Each piece is its own tarball so you only download what you want.
`koollook-0.7.6.tar.zst` is the full bundle (every piece + chooser `install.sh`).

```bash
tar -I zstd -xf koollook-0.7.6.tar.zst
cd koollook-0.7.6
./install.sh --help
./install.sh                  # yes/no per component
./install.sh --all            # all files, keep your current look
./install.sh --all --apply    # also switch to Koollook colors/icons/title bar
./install.sh --muhurta --hora
./install.sh --splash --colors --titlebar --plasma
```

Splash wordmark: **KoollooK**. Title bar pack is `koollook-titlebar` (KWin Aurorae engine unchanged).

## 0.7.6

- Weather station picker matches Plasma Weather Report: search by town, all providers, auto-select first station
- Choosing a station enables Apply and actually saves provider/location
- Weather, Calendar, and Planisphere docs: how each relates to Plasma Clock / Weather Report / location
- Calendar: event text under the day number, small font; month grid load fix
- Planisphere: planet names from location country (KDE locale data) or Plasma language
## 0.7.5

- **Koollook Muhurta** and **Koollook Hora** widgets with shared sunrise-based timekeeping
- Standalone browser pages in `web/muhurta/` and `web/hora/`
- Dotted title bar dot color tuned for the KoollooK light palette

## 0.7.4

- **Koollook Light** color scheme + global theme (Dark remains default; one Plasma style)
- Aqua: Rachel Alucard / observer (cream, crimson, gold)
- Eesti: white car, classy gray, xenon blue, black wheels/chrome
- Dotted title bar follows the active color scheme; dots use Tooltip Background

## Assets

| File | What |
|------|------|
| `koollook-0.7.6.tar.zst` | Full bundle + chooser `install.sh` |
| `com.koollook.*.plasmoid` | Single widgets (Store-style) |
| `koollook-colors-0.7.6.tar.zst` | Color schemes |
| `koollook-icons-0.7.6.tar.zst` | Griffin icons |
| `koollook-plasma-0.7.6.tar.zst` | Plasma style |
| `koollook-titlebar-0.7.6.tar.zst` | KoollooK title bar |
| `koollook-dotted-0.7.6.tar.zst` | Koollook Dotted title bar |
| `koollook-splash-0.7.6.tar.zst` | Plasma splash (KoollooK + Light) |
| `koollook-sddm-0.7.6.tar.zst` | Login theme |
| `koollook-plymouth-0.7.6.tar.zst` | Boot splash |
| `koollook-wallpaper-0.7.6.tar.zst` | Default wallpaper |
| `koollook-wallpaper-1` … `7` | Extra wallpapers (large) |
| `koollook-wallpaper-Koollook-Light-0.7.6.tar.zst` | Light griffin wallpaper |
| `koollook-accessibility-0.7.6.tar.zst` | STT helper |

Widgets: Planisphere, Calendar, Weather, Muhurta, Hora, STT Clip, STT tray, Wavebar.
Window decorations: **Koollook** and **Koollook Dotted** (`--dotted`).
Global themes: **Koollook** (dark) and **Koollook Light**.

After install: `kquitapp6 plasmashell; kstart plasmashell`
