vscodium)
    name="VSCodium"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        archiveName="VSCodium.arm64.[0-9.]*.dmg"
    elif [[ $(arch) == "i386" ]]; then
        archiveName="VSCodium.x64.[0-9.]*.dmg"
    fi
    downloadURL="$(downloadURLFromGit VSCodium vscodium)"
    appNewVersion="$(versionFromGit VSCodium vscodium)"
    expectedTeamID="VC39D2VNQ7"
    blockingProcesses=( Electron VSCodium )
    ;;
