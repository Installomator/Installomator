zipic)
    name="Zipic"
    type="dmg"
    appNewVersion=$(curl -fs "https://releases.5km.tech/zipic/appcast.xml" | xpath '(//rss/channel/item/sparkle:shortVersionString)[1]' 2>/dev/null | cut -d ">" -f2 | cut -d "<" -f1)
    downloadURL="https://releases.5km.tech/zipic/Zipic%20${appNewVersion}.dmg"
    expectedTeamID="SS9NT29VA7"
    ;;
