# KoollooK Weather

Plasma 6 applet (`com.koollook.weather`). Same forecast sources and station search as **Plasma Weather Report** (`org.kde.plasma.weather`), drawn in the KoollooK glass frame.

## What it shares with Plasma Weather Report

KDE ships weather *ions* (provider plugins): BBC Weather, NOAA, German Weather Service (DWD), wetter.com, and Environment Canada. Weather Report and KoollooK Weather both search those ions.

Type a town, city, or address in **Configure KoollooK Weather → Weather**. After a short pause the list fills with `Place (Provider)` rows, the first match is selected (same quality order as Weather Report: NOAA / Environment Canada, then BBC, then DWD; wetter.com last), and **Apply** writes the station.

Open-Meteo is extra in KoollooK: geocoding-api.open-meteo.com for the place, then api.open-meteo.com for the forecast. It shows up in the same list as `(Open-Meteo)`.

## What it does not share

| | KoollooK Weather | Plasma Weather Report |
|--|------------------|------------------------|
| Saved station | This applet’s config (`source`, `provider`, `placeInfo`) | That applet’s config |
| System Settings → Location / Night Time / geolocation | Not read | Not used for the station either; both pick a station in the widget |
| Layout | KoollooK glass, Weather Report-style current + hourly + week | Breeze Weather Report |

Changing the station here does not change Weather Report on the same desktop, and the other way around. You can run both; they just do not share one “KDE weather location”.

Planisphere, Muhurta, and Hora use their own location search (Open-Meteo geocoding / lat,lon), not this weather station.

## How to set the station

1. Right-click the widget → **Configure KoollooK Weather…** → **Weather**.
2. Current **Location** and **Provider** are shown at the top.
3. In **Enter location**, type a town or address (two or more characters).
4. Wait for the list. The first row is already chosen; click another to switch provider or place.
5. **Apply**.

Clearing the search box restores the last saved station. Temperature unit (C/F) is on the same page.

## Data after Apply

- BBC: BBC Weather aggregated forecast for the place id.
- NOAA, DWD, wetter.com, Environment Canada: Plasma `weather` data engine (same ions Weather Report uses).
- Open-Meteo: latitude/longitude stored on the applet (also encoded in `source`).

Icons are Breeze `weather-*` names, same family as Weather Report.
