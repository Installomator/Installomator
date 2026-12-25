tldv)
    name="tldv"
    type="dmg"
    appNewVersion=$(curl -fs "https://releases.tldv.io/latest-mac.yml" | awk '/^version:/ {print $2}')
    if [[ $(arch) == "arm64" ]]; then
        downloadURL="https://releases.tldv.io/tldv-${appNewVersion}-arm64.dmg"
    else
        downloadURL="https://releases.tldv.io/tldv-${appNewVersion}.dmg"
    fi
    expectedTeamID="WDASY37SGG"
    ;;
