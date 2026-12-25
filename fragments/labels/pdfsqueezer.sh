pdfsqueezer)
    name="PDF Squeezer"
    type="dmg"
    downloadURL="https://www.witt-software.com/downloads/pdfsqueezer/PDF%20Squeezer.dmg"
    appNewVersion=$(curl -fs "https://www.witt-software.com/downloads/pdfsqueezer/pdfsq4-appcast.xml" | xpath '(//rss/channel/item/enclosure/@sparkle:shortVersionString)[1]' 2>/dev/null | cut -d '"' -f2)
    expectedTeamID="GH2Y99U35Z"
    ;;
