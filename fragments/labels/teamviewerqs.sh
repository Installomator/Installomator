teamviewerqs)
    name="TeamViewerQS"
    type="dmg"
    downloadURL="https://download.teamviewer.com/download/TeamViewerQS.dmg"
    appNewVersion=$(curl -fsL "https://www.teamviewer.com/en/download/portal/macos/" | grep -oE "Current version<\!--.*-->[0-9]+.[0-9]+.[0-9]+" | grep -oE "[0-9]+.[0-9]+.[0-9]+")
    expectedTeamID="H7UGFBUGV6"
    ;;
