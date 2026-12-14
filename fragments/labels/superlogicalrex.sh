superlogicalrex)
    name="Rex"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        appcastXML=$(curl -fsL "https://dl.superlogical.com/public/rex-app/stable-arm64/appcast.xml")
    else
        appcastXML=$(curl -fsL "https://dl.superlogical.com/public/rex-app/stable-x86_64/appcast.xml")
    fi
    downloadURL=$(echo "$appcastXML" | xpath 'string(//rss/channel/item[1]/enclosure/@url)' 2>/dev/null)
    appNewVersion=$(echo "$appcastXML" | xpath 'string(//rss/channel/item[1]/sparkle:shortVersionString)' 2>/dev/null)
    expectedTeamID="AG92C3PT77"
    ;;
