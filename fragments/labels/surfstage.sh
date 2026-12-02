surfstage)
    name="SurfStage"
    type="dmg"
    downloadURL="https://releases.surfstage.co/downloads/SurfStage-latest.dmg"
    appNewVersion=$(curl -fsL "https://releases.surfstage.co/appcast.xml" | xpath '(//item[not(sparkle:channel)])[1]/sparkle:shortVersionString/text()' 2>/dev/null)
    expectedTeamID="4U85R8YXNR"
    ;;
