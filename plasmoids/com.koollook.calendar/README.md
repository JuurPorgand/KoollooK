# KoollooK Calendar

Plasma 6 applet (`com.koollook.calendar`). Month grid and upcoming events in the KoollooK glass frame.

## What it shares with Plasma

It uses the same **calendar event plugins** as the Digital Clock popup:

- `holidaysevents` — regional holidays (`org.kde.plasma.holidayevents`)
- `astronomicalevents` — moon phases and similar sky events

The **Holidays** config page is Plasma’s `HolidayRegionsConfig` (KHolidays). Regions you enable there are the same catalog Digital Clock uses. First day of week and week numbers are the Plasma Calendar properties (`firstDayOfWeek`, `showWeekNumbers`).

## What it does not share

| | KoollooK Calendar | Digital Clock calendar |
|--|-------------------|------------------------|
| Chrome | KoollooK glass, split events + month | Breeze month popup |
| Month cells | Day number on top; event name under it, small font | Plasma DayDelegate (number and sublabel can overlap) |
| Saved options | This applet’s config | Clock applet config |

Holiday *regions* live in the KDE holidays system, but the on/off plugins and lookahead are per widget. This is not KOrganizer and does not replace the Clock calendar.

## Configure

Right-click → **Configure KoollooK Calendar…**

- **Calendar:** first day of week, week numbers, how far “upcoming” looks (7–60 days), holidays on/off, sky events on/off.
- **Holidays:** search and enable KDE holiday regions (same list as Clock).
- **Appearance:** shared KoollooK glass (copy/paste style with Weather and Planisphere).

Days with events show a short name under the date. The left list groups **today**, **this week**, and **upcoming**.
