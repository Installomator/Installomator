opendisk)
    name="OpenDisk"
    type="zip"
    openDiskAppcast="$(curl -fsL "https://opendisk.app/appcast.xml")"
    appNewVersion="$(printf '%s' "$openDiskAppcast" | xpath 'string((/rss/channel/item)[1]/sparkle:shortVersionString)' 2>/dev/null)"
    downloadURL="$(printf '%s' "$openDiskAppcast" | xpath 'string((/rss/channel/item)[1]/enclosure/@url)' 2>/dev/null)"
    expectedTeamID="3NT3PH4U3S"
    ;;
