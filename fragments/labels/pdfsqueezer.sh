pdfsqueezer)
    name="PDF Squeezer"
    type="dmg"
    downloadURL="https://www.witt-software.com/downloads/pdfsqueezer/PDF%20Squeezer.dmg"
    # The appcast name carries the major version: read the newest major that has releases
    for pdfsqueezerMajor in 5 4; do
        appNewVersion=$(curl -fs "https://www.witt-software.com/downloads/pdfsqueezer/pdfsq${pdfsqueezerMajor}-appcast.xml" | xpath '(//rss/channel/item/enclosure/@sparkle:shortVersionString)[1]' 2>/dev/null | cut -d '"' -f2)
        [[ -n "$appNewVersion" ]] && break
    done
    expectedTeamID="GH2Y99U35Z"
    ;;
