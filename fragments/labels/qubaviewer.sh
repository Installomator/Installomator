qubaviewer)
    name="Quba"
    type="dmg"
    archiveName="Quba-[0-9.]*-macos-arm64.dmg"
    if [[ $(arch) == "arm64" ]]; then
        downloadURL="$(downloadURLFromGit ZUGFeRD quba-viewer)"
    else
        printlog "Quba is only compatible with Apple Silicon (arm64) Macs." ERROR
        cleanupAndExit 95 "Quba requires Apple Silicon" ERROR
    fi
    appNewVersion=$(versionFromGit ZUGFeRD quba-viewer)
    expectedTeamID="W92KCRC9LM"
    ;;
