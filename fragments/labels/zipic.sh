zipic)
    name="Zipic"
    type="dmg"
    zipicFeed=$(curl -fs "https://releases.5km.tech/zipic/appcast.xml")
    appNewVersion=$(echo "$zipicFeed" | xpath '(//rss/channel/item/sparkle:shortVersionString)[1]' 2>/dev/null | cut -d ">" -f2 | cut -d "<" -f1)
    downloadURL=$(echo "$zipicFeed" | xpath '(//rss/channel/item/enclosure/@url)[1]' 2>/dev/null | cut -d '"' -f2)
    expectedTeamID="SS9NT29VA7"
    ;;
