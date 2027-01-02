tailrove)
    name="TailRove"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        if ! is-at-least 14 "$installedOSversion"; then
            cleanupAndExit 15 "TailRove requires macOS 14 or later." ERROR
        fi
        appNewVersion=$(versionFromGit TailRove TailRove)
        downloadURL=$(archiveName="TailRove-.*-arm64-notarized[.]dmg" downloadURLFromGit TailRove TailRove)
    else
        printlog "TailRove is only compatible with Apple Silicon (arm64) Macs." ERROR
        cleanupAndExit 95 "TailRove requires Apple Silicon" ERROR
    fi
    expectedTeamID="TPSY7K2WF2"
    ;;
