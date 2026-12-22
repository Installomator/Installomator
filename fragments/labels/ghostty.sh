ghostty)
    name="ghostty"
    appName="Ghostty.app"
    type="dmg"
    ghosttyAppcast="$(curl -fsL "https://release.files.ghostty.org/appcast.xml")"
    appNewVersion="$(printf '%s' "$ghosttyAppcast" | xpath '(//rss/channel/item)[last()]/sparkle:shortVersionString/text()' 2>/dev/null)"
    downloadURL="$(printf '%s' "$ghosttyAppcast" | xpath 'string((//rss/channel/item)[last()]/enclosure/@url)' 2>/dev/null)"
    expectedTeamID="24VZTF6M5V"
    ;;
