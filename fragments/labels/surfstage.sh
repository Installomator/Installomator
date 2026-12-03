surfstage)
    name="SurfStage"
    type="zip"
    downloadURL=$(curl -fsL "https://releases.surfstage.co/appcast.xml" | xpath 'string((//item[not(sparkle:channel)])[1]/enclosure/@url)' 2>/dev/null)
    appNewVersion=$(curl -fsL "https://releases.surfstage.co/appcast.xml" | xpath '(//item[not(sparkle:channel)])[1]/sparkle:shortVersionString/text()' 2>/dev/null)
    expectedTeamID="4U85R8YXNR"
    ;;
