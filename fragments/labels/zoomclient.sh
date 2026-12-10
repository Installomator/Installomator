zoomclient)
    name="zoom.us"
    type="pkg"
    versionKey="CFBundleVersion"
    if [[ $(arch) == i386 ]]; then
        zoomLatestURL="https://zoom.us/client/latest/Zoom.pkg"
    elif [[ $(arch) == arm64 ]]; then
        zoomLatestURL="https://zoom.us/client/latest/Zoom.pkg?archType=arm64"
    fi
    downloadURL=$(curl -fsIL -o /dev/null -w '%{url_effective}' "$zoomLatestURL")
    [[ "$downloadURL" =~ '^https://cdn[.]zoom[.]us/prod/([0-9]+([.][0-9]+)+)/(arm64/)?Zoom[.]pkg$' ]] || cleanupAndExit 2 "Could not resolve Zoom download URL and version" ERROR
    appNewVersion="${match[1]}"
    expectedTeamID="BJ4HAAB9B3"
    ;;
