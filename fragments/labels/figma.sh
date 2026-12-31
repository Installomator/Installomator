figma)
    name="Figma"
    type="zip"
    if [[ $(arch) == "arm64" ]]; then
        figmaFeed=$(curl -fsL "https://desktop.figma.com/mac-arm/RELEASE.json")
    elif [[ $(arch) == "i386" ]]; then
        figmaFeed=$(curl -fsL "https://desktop.figma.com/mac/RELEASE.json")
    fi
    downloadURL=$(getJSONValue "$figmaFeed" "url")
    appNewVersion=$(getJSONValue "$figmaFeed" "version")
    expectedTeamID="T8RA8NE3B7"
    ;;
