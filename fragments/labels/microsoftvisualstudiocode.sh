microsoftvisualstudiocode|\
visualstudiocode)
    name="Visual Studio Code"
    type="zip"
    appNewVersion=$(getJSONValue "$(curl -fsL "https://update.code.visualstudio.com/api/releases/stable")" "[0]")
    if [[ $(arch) == "arm64" ]]; then
        downloadURL="https://update.code.visualstudio.com/latest/darwin-arm64/stable"
    else
        downloadURL="https://update.code.visualstudio.com/latest/darwin-universal/stable"
    fi
    expectedTeamID="UBF8T346G9"
    blockingProcesses=( Code )
    ;;
