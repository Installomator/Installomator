tailrove)
    name="TailRove"
    type="dmg"
    if [[ $(arch) == "arm64" ]]; then
        if ! is-at-least 14 "$installedOSversion"; then
            cleanupAndExit 15 "TailRove requires macOS 14 or later." ERROR
        fi
        appNewVersion=$(versionFromGit TailRove TailRove)
        if [[ ! $appNewVersion =~ '^[0-9]+\.[0-9]+\.[0-9]+$' ]]; then
            cleanupAndExit 14 "Could not determine the latest TailRove version." ERROR
        fi
        downloadURL="https://github.com/TailRove/TailRove/releases/download/v${appNewVersion}/TailRove-${appNewVersion}-arm64-notarized.dmg"
    else
        printlog "TailRove is only compatible with Apple Silicon (arm64) Macs." ERROR
        cleanupAndExit 95 "TailRove requires Apple Silicon" ERROR
    fi
    expectedTeamID="TPSY7K2WF2"
    ;;
