surfstage)
    name="SurfStage"
    type="zip"
    sparkleData=$(curl -fsL "https://releases.surfstage.co/appcast.xml")
    downloadURL=$(echo "$sparkleData" | xpath 'string((//item[not(sparkle:channel)])[1]/enclosure/@url)' 2>/dev/null)
    appNewVersion=$(echo "$sparkleData" | xpath 'string((//item[not(sparkle:channel)])[1]/sparkle:shortVersionString)' 2>/dev/null)
    expectedTeamID="4U85R8YXNR"
    ;;
