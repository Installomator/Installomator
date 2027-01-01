tldv)
    name="tldv"
    type="dmg"
    tldvFeed=$(curl -fs "https://releases.tldv.io/latest-mac.yml")
    appNewVersion=$(echo "$tldvFeed" | awk '/^version:/ {print $2; exit}')
    if [[ $(arch) == "arm64" ]]; then
        downloadURL="https://releases.tldv.io/$(echo "$tldvFeed" | awk '/url:/ && /arm64/ && /\.dmg$/ {print $3; exit}')"
    else
        downloadURL="https://releases.tldv.io/$(echo "$tldvFeed" | awk '/url:/ && !/arm64/ && /\.dmg$/ {print $3; exit}')"
    fi
    expectedTeamID="WDASY37SGG"
    ;;
