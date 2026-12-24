atlassianrovo)
    name="Rovo"
    type="zip"
    if [[ $(arch) == "arm64" ]]; then
        rovoFeed=$(curl -fsL "https://update-nucleus.atlassian.com/Rovo/ab876fec02b18c01975d60c1cd8e2615/darwin/arm64/99/RELEASES.json")
    elif [[ $(arch) == "i386" ]]; then
        rovoFeed=$(curl -fsL "https://update-nucleus.atlassian.com/Rovo/ab876fec02b18c01975d60c1cd8e2615/darwin/x64/99/RELEASES.json")
    fi
    appNewVersion=$(getJSONValue "$rovoFeed" "currentRelease")
    downloadURL=$(getJSONValue "$rovoFeed" "releases.find(r => r.version === \"$appNewVersion\").updateTo.url")
    expectedTeamID="UPXU4CQZ5P"
    ;;
