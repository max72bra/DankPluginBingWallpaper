# Wallpaper of the Day Widget

A fresh new daily wallpaper downloaded from a famous portal.

Works with Dux Shell >= 2.0.0 (formerly DankMaterialShell).

## Features

Download the daily image from Bing and set it as your desktop background.

The plugin checks for a new image every 3 hours, or only at a fixed daily time if daily refresh is enabled.
It only changes the wallpaper when Bing publishes a new image, so a wallpaper you pick yourself is left alone.
Network access is limited to `www.bing.com` (the `HPImageArchive` API and the image itself).

## Installation

1. Open DMS Settings → Plugins
2. Click "Scan for Plugins"
3. Browse for `Wallpaper of the Day` 3rd party plugin
4. Install and enable it

## Settings

No settings required.

Optional: notifications, daily refresh time, and the Bing region (defaults to your system locale).

## Translations

The interface is in English and follows the Dux Shell language (Settings → Locale). Available translations: French, German, Italian, Japanese, Korean, Russian, Simplified Chinese and Spanish (`translations/`). They were machine-assisted: corrections from native speakers are welcome.

To add a language, copy `translations/it.json` to `translations/<locale>.json` (e.g. `pt_BR.json`) and translate the values. Each key is the English text. Missing terms fall back to English. Reload with `dms ipc call plugins reload wallpaperBing`.

## Requirements

- `curl`
- `inotify-tools`
- `libnotify` (`notify-send`, used for the optional desktop notification)
