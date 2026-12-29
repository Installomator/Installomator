docker)
    name="Docker"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        dockerJSON=$(curl -fsL "https://desktop.docker.com/mac/main/arm64/appcast.json")
    elif [[ $(arch) == "i386" ]]; then
        dockerJSON=$(curl -fsL "https://desktop.docker.com/mac/main/amd64/appcast.json")
    fi
    downloadURL=$(getJSONValue "$dockerJSON" 'Items[0].Artifacts.filter(a => a.Type === "dmg")[0].URL')
    appNewVersion=$(getJSONValue "$dockerJSON" "Items[0].AppVersion")
    CLIInstaller="Docker.app/Contents/MacOS/install"
    CLIArguments=(--accept-license)
    if [[ "${currentUser}" != "loginwindow" ]]; then
        CLIArguments+=(--user "${currentUser}")
    fi
    expectedTeamID="9BNSXJN65R"
    blockingProcesses=( "Docker Desktop" )
    ;;
