tablepro)
    name="TablePro"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        archiveName="arm64.dmg"
    else
        archiveName="x86_64.dmg"
    fi
    downloadURL="$(downloadURLFromGit TableProApp TablePro)"
    appNewVersion="$(versionFromGit TableProApp TablePro)"
    expectedTeamID="D7HJ5TFYCU"
    ;;
