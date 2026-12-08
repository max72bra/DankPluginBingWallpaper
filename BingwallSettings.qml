import QtQuick
import qs.Common
import qs.Widgets
import qs.Modules.Plugins

PluginSettings {
    id: root
    pluginId: "wallpaperBing"

    StyledText {
        width: parent.width
        text: I18n.trFor("wallpaperBing", "A wallpaper downloader from Bing")
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Bold
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: I18n.trFor("wallpaperBing", "Regional settings")
        font.pixelSize: Theme.fontSizeMedium
        font.weight: Font.Bold
        color: Theme.primary
    }

    SelectionSetting {
        settingKey: "bingRegion"
        label: I18n.trFor("wallpaperBing", "Bing region")
        description: I18n.trFor("wallpaperBing", "Region used to pick the Bing image of the day. Automatic uses your system locale. Markets not listed here are treated by Bing as Rest of World.")
        defaultValue: "auto"
        options: [
            { label: I18n.trFor("wallpaperBing", "Automatic (system locale)"), value: "auto" },
            { label: I18n.trFor("wallpaperBing", "Brazil (pt-BR)"),            value: "pt-BR" },
            { label: I18n.trFor("wallpaperBing", "Canada (en-CA)"),            value: "en-CA" },
            { label: I18n.trFor("wallpaperBing", "Canada (fr-CA)"),            value: "fr-CA" },
            { label: I18n.trFor("wallpaperBing", "China (zh-CN)"),             value: "zh-CN" },
            { label: I18n.trFor("wallpaperBing", "France (fr-FR)"),            value: "fr-FR" },
            { label: I18n.trFor("wallpaperBing", "Germany (de-DE)"),           value: "de-DE" },
            { label: I18n.trFor("wallpaperBing", "India (en-IN)"),             value: "en-IN" },
            { label: I18n.trFor("wallpaperBing", "Italy (it-IT)"),             value: "it-IT" },
            { label: I18n.trFor("wallpaperBing", "Japan (ja-JP)"),             value: "ja-JP" },
            { label: I18n.trFor("wallpaperBing", "Spain (es-ES)"),             value: "es-ES" },
            { label: I18n.trFor("wallpaperBing", "United Kingdom (en-GB)"),    value: "en-GB" },
            { label: I18n.trFor("wallpaperBing", "United States (en-US)"),     value: "en-US" },
            // Bing has no ROW market code; en-NZ is served the shared ROW image.
            { label: I18n.trFor("wallpaperBing", "Rest of World (ROW)"),       value: "en-NZ" }
        ]
    }

    StyledText {
        width: parent.width
        text: I18n.trFor("wallpaperBing", "General settings")
        font.pixelSize: Theme.fontSizeMedium
        font.weight: Font.Bold
        color: Theme.primary
    }

    ToggleSetting {
        settingKey: "notifications"
        label: I18n.trFor("wallpaperBing", "Send me a notification")
        description: I18n.trFor("wallpaperBing", "Show desktop notifications whenever a new wallpaper is downloaded and applied")
        defaultValue: true
    }
    
    ToggleSetting {
        settingKey: "deleteOld"
        label: I18n.trFor("wallpaperBing", "Keep only the last wallpaper")
        description: I18n.trFor("wallpaperBing", "Deletes previous wallpapers, keeping only the latest one. If disabled, it may consume disk space over time.")
        defaultValue: true
    }

    ToggleSetting {
        settingKey: "GnomeExtensionBingWallpaperCompatibility"
        label: I18n.trFor("wallpaperBing", "Enable compatibility with\nGnome Extension Bing Wallpaper")
        description: I18n.trFor("wallpaperBing", "Store images in the same location as the Gnome Extension Bing Wallpaper (usually ~/Pictures/BingWallpaper)")
        defaultValue: false
    }
    
    ToggleSetting {
        settingKey: "enableDailyRefresh"
        label: I18n.trFor("wallpaperBing", "Enable daily refresh at specific time")
        description: I18n.trFor("wallpaperBing", "Change the wallpaper only at a specific time each day (replaces the 3-hour check). If Bing has not published today's image yet, it retries every 30 minutes.")
        defaultValue: false
    }

    StringSetting {
        settingKey: "dailyRefreshTime"
        label: I18n.trFor("wallpaperBing", "Daily refresh time (24h format)")
        description: I18n.trFor("wallpaperBing", "Time to refresh wallpaper daily (format: HH:MM, e.g., 09:00 for 9 AM). Only used if daily refresh is enabled above.")
        defaultValue: "09:00"
    }
}
