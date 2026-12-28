claudedesktop)
    name="Claude"
    type="zip"
    if [[ $(arch) == "arm64" ]]; then
        releaseFeed=$(curl -fsL "https://downloads.claude.ai/releases/darwin/arm64/RELEASES.json")
    else
        releaseFeed=$(curl -fsL "https://downloads.claude.ai/releases/darwin/universal/RELEASES.json")
    fi
    appNewVersion=$(getJSONValue "${releaseFeed}" "currentRelease")
    downloadURL=$(getJSONValue "${releaseFeed}" "releases[0].updateTo.url")
    expectedTeamID="Q6L2SF6YDW"
    blockingProcesses=( "Claude" "Claude Helper" )
    ;;
