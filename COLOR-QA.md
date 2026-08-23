# KoollooK color-scheme QA

Started 2026-08-22 during the Grok-to-Codex migration. Canonical project: `/opt/Grok/plasmoids/koollook-widgets`.

## Test contract

- Test only the color scheme. Do not install, add, or use a KoollooK widget.
- Keep the current window decoration unchanged while comparing Aqua, Eesti, and Liwi.
- Test both active and inactive windows, light/dark content where applicable, and normal/hover/focus/selected/disabled states.
- Record the exact scheme, application, surface, state, expected appearance, observed appearance, and screenshot path for every issue.
- Do not change a color because it is merely unfamiliar; change it only when it is unreadable, inconsistent with the palette intent, missing, or visibly broken in a real KDE surface.

## Apply and verify

From a running Plasma session:

```bash
plasma-apply-colorscheme KoollookAqua
kreadconfig6 --file kdeglobals --group General --key ColorScheme
```

Use `KoollookEesti` and `KoollookLiwi` for the next two passes. This changes only the selected KDE color scheme; it does not install or start widgets.

To return to the baseline:

```bash
plasma-apply-colorscheme Koollook
```

## Surfaces to inspect for each scheme

1. System Settings: navigation, page background, headings, buttons, checkboxes, sliders, tabs, links, warnings, disabled controls, search field, tooltips.
2. Dolphin: view background, folder/file text, selected row, hover row, sidebar, breadcrumbs, toolbar buttons, inactive window.
3. Konsole: terminal background/foreground, tab bar, active/inactive tab, selection, URL/link, warning/error text, context menu.
4. A normal Qt dialog: title bar, window background, labels, text fields, focus ring, default button, disabled button, menus, tooltip.
5. KWin: active/inactive title bar, title text, all title-bar buttons, hover/focus/pressed states, maximized and restored windows, shadow and borders.
6. Plasma surfaces: panel, task manager, launcher, notifications, clipboard/history popups, system tray popup, desktop context menu.

## Expected role coverage

Check that these roles are visibly usable: `Window`, `View`, `Button`, `Header`, `Selection`, `Tooltip`, `Complementary`, active/inactive `WM` colors, `ForegroundActive`, `ForegroundInactive`, `ForegroundNormal`, links, positive/neutral/negative states, focus and hover decorations, and disabled controls.

## Scheme passes

### Aqua — `KoollookAqua`

- Status: pending
- Expected identity: cream background, crimson emphasis, gold highlight.
- Issues:

### Eesti — `KoollookEesti`

- Status: pending
- Expected identity: white/gray base, xenon blue emphasis, black/dark text.
- Issues:

### Liwi — `KoollookLiwi`

- Status: pending
- Expected identity: deep green base, green emphasis, blue focus/selection, light text.
- Issues:

## Change log

| Date | Scheme | File(s) changed | Change | Reason | Retest |
|------|--------|-----------------|--------|--------|--------|
