edits)
    name="Edits"
    type="dmg"
    if [[ $(arch) != "arm64" ]]; then
        cleanupAndExit 95 "Edits is only available for Apple Silicon" ERROR
    fi
    editsFeed=$(curl -fsL "https://edits.instagram.com/macos/appcast.xml")
    downloadURL=$(echo "$editsFeed" | xpath '(//rss/channel/item/enclosure/@url)[1]' 2>/dev/null | cut -d '"' -f2 | sed 's/&amp;/\&/g')
    appNewVersion=$(echo "$downloadURL" | sed -E 's/.*Edits-([0-9.]+)\.dmg.*/\1/')
    versionKey="FBAppVersion"
    expectedTeamID="777W53UFB2"
    ;;
