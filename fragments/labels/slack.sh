slack)
    name="Slack"
    type="pkg"
    if [[ $(arch) == "arm64" ]]; then
        slackArch="arm64"
    else
        slackArch="universal"
    fi
    downloadURL="https://slack.com/api/desktop.latestRelease?redirect=1&variant=pkg&arch=${slackArch}"
    appNewVersion=$( curl -fsIL "${downloadURL}" | grep -i "^location" | cut -d "/" -f7 )
    expectedTeamID="BQR82RBBHL"
    ;;
