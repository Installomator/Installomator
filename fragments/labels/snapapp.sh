snapapp)
    name="SnapApp"
    type="zip"
    downloadURL="https://snapapp.im/downloads/snapapp-mac.zip"
    appNewVersion=$(curl -fsL "https://snapapp.im/updates/appcast.xml" | xpath '(//rss/channel/item/sparkle:shortVersionString/text())[1]' 2>/dev/null)
    expectedTeamID="ZX9KHY6763"
    ;;
